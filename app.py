from flask import Flask, render_template, request, redirect
from flask_mysqldb import MySQL

app = Flask(__name__)

# MariaDB Configuration
app.config['MYSQL_HOST'] = 'localhost'
app.config['MYSQL_USER'] = 'root'
app.config['MYSQL_PASSWORD'] = '11121'
app.config['MYSQL_DB'] = 'homeControl'

mysql = MySQL(app)

@app.route("/")
def hello_world():
    return render_template('index.html')

@app.route('/auth', methods=['POST'])
def authenticate():
    u_name = request.form['username']
    pass_wd = request.form['password']

    cur = mysql.connection.cursor()
    
    # Querying by username and password
    query = "SELECT * FROM credential WHERE username = %s AND password = %s"
    cur.execute(query, (u_name, pass_wd))
    
    user = cur.fetchone()
    cur.close()
    
    if user:
        # Load dashboard if user exists
        return render_template('dashboard.html')
    else:
        # Return alert script if login fails
        return '<script> alert("Invalid username or password"); window.location.href="/";</script>'
    
if __name__ == "__main__":
    app.run(debug=True)