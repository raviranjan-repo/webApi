# Node.js Express Web API with PostgreSQL and JWT Authentication

A complete web API built with Node.js, Express, PostgreSQL, and JWT authentication.

## Prerequisites

- Node.js (v14 or higher)
- npm or yarn
- PostgreSQL (v12 or higher)

## Features

- Express.js server
- PostgreSQL database integration
- User authentication with JWT tokens
- Password hashing with bcryptjs
- CORS support
- Environment-based configuration
- Comprehensive error handling

## Project Structure

```
webApi/
├── config/
│   └── database.js          # PostgreSQL connection configuration
├── database/
│   └── schema.sql           # Database schema and table definitions
├── routes/
│   └── auth.js              # Authentication routes (login, register, verify)
├── server.js                # Main Express application
├── package.json             # Project dependencies
├── .env                     # Environment variables
├── .gitignore               # Git ignore file
└── README.md                # This file
```

## Installation

### 1. Install Dependencies

```bash
npm install
```

### 2. Configure PostgreSQL

#### Create Database and User

```sql
CREATE DATABASE webapi_db;
CREATE USER postgres WITH PASSWORD 'your_password';
ALTER ROLE postgres SET client_encoding TO 'utf8';
ALTER ROLE postgres SET default_transaction_isolation TO 'read committed';
ALTER ROLE postgres SET default_transaction_deferrable TO on;
ALTER ROLE postgres SET default_transaction_deferrable TO on;
ALTER ROLE postgres SET timezone TO 'UTC';
GRANT ALL PRIVILEGES ON DATABASE webapi_db TO postgres;
```

Or if you already have a postgres user, you can just create the database:

```sql
CREATE DATABASE webapi_db;
```

#### Create Tables

Run the schema file to create tables:

```bash
psql -U postgres -d webapi_db -f database/schema.sql
```

### 3. Configure Environment Variables

Edit the `.env` file with your PostgreSQL credentials:

```env
PORT=5000
NODE_ENV=development

DB_HOST=localhost
DB_PORT=5432
DB_NAME=webapi_db
DB_USER=postgres
DB_PASSWORD=your_password

JWT_SECRET=your_jwt_secret_key_change_this_in_production
JWT_EXPIRES_IN=7d
```

## Running the Application

### Development Mode (with auto-reload)

```bash
npm run dev
```

### Production Mode

```bash
npm start
```

The server will start on `http://localhost:5000`

## API Endpoints

### 1. Register User

**Endpoint:** `POST /api/auth/register`

**Request Body:**
```json
{
  "name": "John Doe",
  "email": "john@example.com",
  "password": "password123",
  "confirmPassword": "password123"
}
```

**Response:**
```json
{
  "success": true,
  "message": "User registered successfully",
  "user": {
    "id": 1,
    "email": "john@example.com",
    "name": "John Doe"
  }
}
```

### 2. Login User

**Endpoint:** `POST /api/auth/login`

**Request Body:**
```json
{
  "email": "john@example.com",
  "password": "password123"
}
```

**Response:**
```json
{
  "success": true,
  "message": "Login successful",
  "token": "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...",
  "user": {
    "id": 1,
    "email": "john@example.com",
    "name": "John Doe"
  }
}
```

### 3. Verify Token

**Endpoint:** `POST /api/auth/verify-token`

**Headers:**
```
Authorization: Bearer <your_jwt_token>
```

**Response:**
```json
{
  "success": true,
  "message": "Token is valid",
  "user": {
    "id": 1,
    "email": "john@example.com",
    "name": "John Doe",
    "iat": 1234567890,
    "exp": 1234567890
  }
}
```

### 4. Health Check

**Endpoint:** `GET /api/health`

**Response:**
```json
{
  "success": true,
  "message": "Server is running",
  "timestamp": "2026-02-19T10:30:00.000Z"
}
```

### 5. Database Status

**Endpoint:** `GET /api/db-status`

**Response:**
```json
{
  "success": true,
  "message": "Database connection is successful",
  "timestamp": "2026-02-19 10:30:00.123456"
}
```

## Testing with cURL or Postman

### Register a User

```bash
curl -X POST http://localhost:5000/api/auth/register \
  -H "Content-Type: application/json" \
  -d '{
    "name": "Test User",
    "email": "test@example.com",
    "password": "password123",
    "confirmPassword": "password123"
  }'
```

### Login

```bash
curl -X POST http://localhost:5000/api/auth/login \
  -H "Content-Type: application/json" \
  -d '{
    "email": "test@example.com",
    "password": "password123"
  }'
```

### Verify Token

```bash
curl -X POST http://localhost:5000/api/auth/verify-token \
  -H "Authorization: Bearer <your_token_here>"
```

### Check Health

```bash
curl http://localhost:5000/api/health
```

## Security Notes

⚠️ **Important for Production:**

1. Change the `JWT_SECRET` in `.env` to a strong, random string
2. Use HTTPS in production
3. Set `NODE_ENV=production` in production
4. Use strong passwords and enforce password policies
5. Implement rate limiting for authentication endpoints
6. Store sensitive data securely
7. Add request validation and sanitization
8. Implement logging and monitoring

## Environment Variables

| Variable | Description | Default |
|----------|-------------|---------|
| `PORT` | Server port | 5000 |
| `NODE_ENV` | Environment mode | development |
| `DB_HOST` | PostgreSQL hostname | localhost |
| `DB_PORT` | PostgreSQL port | 5432 |
| `DB_NAME` | Database name | webapi_db |
| `DB_USER` | Database user | postgres |
| `DB_PASSWORD` | Database password | - |
| `JWT_SECRET` | JWT signing secret | - |
| `JWT_EXPIRES_IN` | JWT expiration time | 7d |

## Dependencies

- **express** - Web framework
- **pg** - PostgreSQL client
- **jsonwebtoken** - JWT token generation and verification
- **bcryptjs** - Password hashing
- **dotenv** - Environment variable management
- **cors** - CORS middleware
- **nodemon** - Development auto-reload (dev dependency)

## Future Enhancements

- [ ] Add refresh token mechanism
- [ ] Implement password reset functionality
- [ ] Add email verification
- [ ] Implement role-based access control
- [ ] Add request validation middleware
- [ ] Add comprehensive logging
- [ ] Add rate limiting
- [ ] Add API documentation (Swagger/OpenAPI)
- [ ] Add integration tests
- [ ] Add unit tests

## License

ISC

## Support

For issues or questions, please create an issue in the repository.
