CREATE DATABASE IF NOT EXISTS lab_db;
CREATE USER IF NOT EXISTS 'lab'@'localhost' IDENTIFIED BY 'lab123';
GRANT ALL PRIVILEGES ON lab_db.* TO 'lab'@'localhost';
FLUSH PRIVILEGES;
USE lab_db;
CREATE TABLE IF NOT EXISTS student_master (
  roll_no INT PRIMARY KEY,
  name VARCHAR(100) NOT NULL,
  email VARCHAR(100),
  course VARCHAR(100)
);
CREATE TABLE IF NOT EXISTS student_marks (
  id INT AUTO_INCREMENT PRIMARY KEY,
  roll_no INT NOT NULL,
  subject1 INT, subject2 INT, subject3 INT,
  total INT, percentage DECIMAL(5,2), result VARCHAR(10),
  FOREIGN KEY (roll_no) REFERENCES student_master(roll_no)
);
