CREATE DATABASE IF NOT EXISTS online_exam; USE online_exam;
CREATE TABLE users(id INT AUTO_INCREMENT PRIMARY KEY, name VARCHAR(80) NOT NULL,
 email VARCHAR(120) NOT NULL UNIQUE, password VARCHAR(100) NOT NULL, role VARCHAR(10) NOT NULL);
CREATE TABLE questions(id INT AUTO_INCREMENT PRIMARY KEY, text VARCHAR(500) NOT NULL,
 a VARCHAR(200) NOT NULL, b VARCHAR(200) NOT NULL, c VARCHAR(200) NOT NULL, d VARCHAR(200) NOT NULL, answer CHAR(1) NOT NULL);
CREATE TABLE results(id INT AUTO_INCREMENT PRIMARY KEY, user_id INT NOT NULL, score INT NOT NULL, total INT NOT NULL,
 taken_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP, FOREIGN KEY(user_id) REFERENCES users(id));
INSERT INTO questions(text,a,b,c,d,answer) VALUES
('Which keyword is used to inherit a class in Java?','implements','extends','inherits','super','b'),
('Which method handles HTTP POST in a servlet?','doGet','service only','doPost','init','c'),
('Which interface runs parameterized SQL in JDBC?','PreparedStatement','ResultSet','DriverManager','Connection','a');
