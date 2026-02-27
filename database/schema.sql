-- Database Schema for Web API

-- Create users table
CREATE TABLE IF NOT EXISTS users (
  id SERIAL PRIMARY KEY,
  name VARCHAR(255) NOT NULL,
  email VARCHAR(255) NOT NULL UNIQUE,
  password VARCHAR(255) NOT NULL,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Create index on email for faster lookups
CREATE INDEX IF NOT EXISTS idx_users_email ON users(email);

-- Sample user (password is 'password123' hashed with bcrypt)
-- Insert this after running bcrypt to hash your desired password
-- INSERT INTO users (name, email, password) VALUES ('Test User', 'test@example.com', '$2a$10$...');
