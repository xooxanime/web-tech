-- Database Setup Script for Experiment 10
CREATE DATABASE IF NOT EXISTS webdb;
USE webdb;

CREATE TABLE IF NOT EXISTS users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    password VARCHAR(255) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    phone VARCHAR(15) NOT NULL
);

-- Sample Data Insertion
INSERT INTO users (name, password, email, phone) VALUES
('Aditya Sharma', 'aditya@pass123', 'aditya.sharma@aktu.ac.in', '9876543210'),
('Priya Verma', 'priya#2026', 'priya.verma@aktu.ac.in', '9812345678'),
('Rahul Singh', 'rahul$secure', 'rahul.singh@aktu.ac.in', '9765432109');
