# Student Registration System

This project is a Java web application that allows users to register students and search student records using JDBC and Tomcat.

## Features

- Register student details through a web form
- Save student records to an H2 database using JDBC
- View all registered students
- Search students by name or email

## Prerequisites

- Java 17 or newer
- Apache Maven
- Apache Tomcat 10 or newer

## Build and Deploy

1. Build the WAR file:

   ```bash
   mvn clean package
   ```

2. Deploy the generated WAR file located at `target/student-registration.war` to Tomcat.

3. Start Tomcat and open:

   ```
   http://localhost:8080/student-registration/
   ```

## Database

This application uses H2 as an embedded JDBC database. The database file is created in the current user's home directory as `~/studentdb.mv.db`.

## Endpoints

- `GET /student-registration/` - display the student registration form
- `POST /student-registration/register` - save student details
- `GET /student-registration/students` - view all student records
- `GET /student-registration/search` - search students by query

## Notes

- The project uses Jakarta Servlet 6.0 API and H2 database.
- If you want to use MySQL or another database, update `StudentDAO` connection settings and JDBC driver dependency.
