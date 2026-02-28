# Makefile for Smart Home Control Project

# Variables
VENV := .myenv
PYTHON := $(VENV)/bin/python
PIP := $(VENV)/bin/pip

.PHONY: all setup db install run clean

# Default target
all: install setup db run

# Setup Python Virtual Environment and Install Dependencies
setup: $(VENV)/bin/activate
$(VENV)/bin/activate: requirement.txt
	@echo "Creating virtual environment..."
	python3 -m venv $(VENV)
	@echo "Installing dependencies from requirement.txt..."
	$(PIP) install -r requirement.txt
	@touch $(VENV)/bin/activate

# Initialize Database
db:
	@echo "Starting MariaDB service..."
	@sudo systemctl start mariadb
	@echo "Configuring database from dbscript.sql..."
	@sudo mysql -u root -e "SOURCE dbscript.sql;"
	@echo "Database initialized successfully."

# Install System Dependencies
install:
	@echo "Installing system packages..."
	@sudo apt update
	@sudo apt install -y mariadb-server python3-venv python3-dev default-libmysqlclient-dev build-essential

# Run the Application
run:
	@echo "Starting Flask application..."
	$(PYTHON) app.py

# Clean up virtual environment
clean:
	@echo "Cleaning up..."
	rm -rf $(VENV)