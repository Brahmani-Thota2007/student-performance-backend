# Student Performance Management System - Backend API

A Spring Boot REST API for managing student performance data with MySQL database integration.

## Features

- Student Management (Create, Read, Update, Delete)
- Performance Tracking (Grades, Attendance)
- REST API endpoints with CORS support
- JPA/Hibernate ORM for database operations
- Cloud-ready deployment configuration

## Technology Stack

- **Framework**: Spring Boot 3.2.0
- **Language**: Java 17
- **Database**: MySQL
- **Build**: Maven
- **ORM**: Spring Data JPA/Hibernate

## API Endpoints

### Students
- `GET /student/all` - Get all students
- `POST /student/add` - Add a new student

### Teachers
- `GET /teacher/all` - Get all teachers
- `POST /teacher/add` - Add a new teacher

## Local Development

### Prerequisites
- Java 17+
- Maven 3.6+
- MySQL 8.0+

### Setup

1. Clone the repository
2. Configure MySQL database:
   ```sql
   CREATE DATABASE student_db;
   ```

3. Update `application.properties`:
   ```properties
   spring.datasource.url=jdbc:mysql://localhost:3306/student_db
   spring.datasource.username=root
   spring.datasource.password=yourpassword
   ```

4. Build and run:
   ```bash
   mvn clean package
   java -jar target/student-performance-1.0.0.jar
   ```

The API will be available at `http://localhost:8080`

## Environment Variables for Cloud Deployment

- `PORT` - Server port (default: 8080)
- `DATABASE_URL` - MySQL connection URL
- `DATABASE_USER` - Database username
- `DATABASE_PASSWORD` - Database password

## Deployment

### Deploying to Railway

1. Push your code to a GitHub repository
2. Go to [Railway.app](https://railway.app)
3. Create a new project and connect your GitHub repository
4. Add MySQL plugin from Railway
5. Set environment variables from the MySQL plugin connection string
6. Railway will automatically build and deploy your application

### Deploying to Render

1. Push your code to a GitHub repository
2. Go to [Render.com](https://render.com)
3. Create a new Web Service and connect your GitHub repository
4. Configure the build command: `mvn clean package -DskipTests`
5. Configure the start command: `java -Dserver.port=$PORT -jar target/student-performance-1.0.0.jar`
6. Add MySQL database or connect to external MySQL service
7. Set environment variables accordingly

## API Response Examples

### Add Student
```bash
POST /student/add
Content-Type: application/json

{
  "name": "John Doe",
  "email": "john@example.com"
}

Response: 
{
  "id": 1,
  "name": "John Doe",
  "email": "john@example.com"
}
```

### Get All Students
```bash
GET /student/all

Response:
[
  {
    "id": 1,
    "name": "John Doe",
    "email": "john@example.com"
  }
]
```

## Error Handling

The API returns appropriate HTTP status codes:
- `200 OK` - Successful request
- `400 Bad Request` - Invalid input
- `404 Not Found` - Resource not found
- `500 Internal Server Error` - Server error

## License

This project is open source and available under the MIT License.

## Support

For issues and questions, please create an issue in the repository.
