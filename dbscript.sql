CREATE DATABASE IF NOT EXISTS homeControl;

USE homeControl;

CREATE TABLE IF NOT EXISTS credential (
    username VARCHAR(100) PRIMARY KEY NOT NULL,
    email VARCHAR(150) NOT NULL,
    password VARCHAR(255) NOT NULL
);

-- Inserting plain text password as requested
INSERT INTO credential(username,email,password) VALUES
('krish','krishborkar07@gmail.com','krish80@');