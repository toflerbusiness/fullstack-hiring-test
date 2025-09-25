-- Initial database setup for hiring test
-- This file will be executed when the MySQL container starts

-- Create database if it doesn't exist (it should already exist from docker-compose)
CREATE DATABASE IF NOT EXISTS hiring_test_db;
USE hiring_test_db;

-- Create users table
CREATE TABLE IF NOT EXISTS user (
    id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(80) NOT NULL UNIQUE,
    email VARCHAR(120) NOT NULL UNIQUE,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    INDEX idx_username (username),
    INDEX idx_email (email)
);

-- Create tasks table
CREATE TABLE IF NOT EXISTS task (
    id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    description TEXT,
    completed BOOLEAN DEFAULT FALSE,
    user_id INT NOT NULL,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    INDEX idx_user_id (user_id),
    INDEX idx_completed (completed),
    FOREIGN KEY (user_id) REFERENCES user(id) ON DELETE CASCADE
);

-- Insert some sample data for testing
INSERT IGNORE INTO user (username, email, created_at) VALUES
('john_doe', 'john@example.com', NOW()),
('jane_smith', 'jane@example.com', NOW()),
('mike_wilson', 'mike@example.com', NOW());

-- Get user IDs for sample tasks
SET @john_id = (SELECT id FROM user WHERE username = 'john_doe');
SET @jane_id = (SELECT id FROM user WHERE username = 'jane_smith');
SET @mike_id = (SELECT id FROM user WHERE username = 'mike_wilson');

-- Insert sample tasks
INSERT IGNORE INTO task (title, description, user_id, completed, created_at) VALUES
('Setup development environment', 'Install and configure all necessary development tools', @john_id, TRUE, NOW()),
('Review project requirements', 'Read through all project documentation and requirements', @jane_id, TRUE, NOW()),
('Implement user authentication', 'Create login and registration functionality', @john_id, FALSE, NOW()),
('Design database schema', 'Plan and implement the database structure', @jane_id, FALSE, NOW()),
('Create API endpoints', 'Implement REST API for user management', @mike_id, FALSE, NOW()),
('Write unit tests', 'Add comprehensive test coverage for all modules', @mike_id, FALSE, NOW()),
('Setup deployment pipeline', 'Configure CI/CD for automated deployments', @john_id, FALSE, NOW()),
('Performance optimization', 'Optimize database queries and application performance', @jane_id, FALSE, NOW());

-- Create some additional tables that candidates might work with
CREATE TABLE IF NOT EXISTS project (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    description TEXT,
    status ENUM('planning', 'active', 'completed', 'on_hold') DEFAULT 'planning',
    start_date DATE,
    end_date DATE,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    INDEX idx_status (status),
    INDEX idx_dates (start_date, end_date)
);

CREATE TABLE IF NOT EXISTS user_project (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    project_id INT NOT NULL,
    role ENUM('member', 'lead', 'admin') DEFAULT 'member',
    joined_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    UNIQUE KEY unique_user_project (user_id, project_id),
    FOREIGN KEY (user_id) REFERENCES user(id) ON DELETE CASCADE,
    FOREIGN KEY (project_id) REFERENCES project(id) ON DELETE CASCADE
);

-- Insert sample projects
INSERT IGNORE INTO project (name, description, status, start_date) VALUES
('Website Redesign', 'Complete overhaul of the company website', 'active', '2025-09-01'),
('Mobile App Development', 'Native mobile application for iOS and Android', 'planning', '2025-10-01'),
('API Integration', 'Integration with third-party services', 'active', '2025-08-15'),
('Performance Monitoring', 'Implementation of application monitoring tools', 'planning', '2025-11-01');

-- Assign users to projects
INSERT IGNORE INTO user_project (user_id, project_id, role) VALUES
(@john_id, 1, 'lead'),
(@jane_id, 1, 'member'),
(@mike_id, 2, 'lead'),
(@john_id, 3, 'member'),
(@jane_id, 3, 'admin');

-- Show some information
SELECT 'Database initialization completed successfully!' as status;
SELECT COUNT(*) as total_users FROM user;
SELECT COUNT(*) as total_tasks FROM task;
SELECT COUNT(*) as total_projects FROM project;