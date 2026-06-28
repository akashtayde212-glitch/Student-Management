# Student Management System
A web-based Student Management System built using Spring Boot, Spring Security, JSP, JPA/Hibernate, and PostgreSQL. The application allows administrators to manage students and courses through a secure and user-friendly dashboard.

## Features

- ✅ User Registration and Login
- ✅ Spring Security Authentication & Authorization
- ✅ Dashboard with Student and Course Statistics
- ✅ Add, View, Update and Delete Students
- ✅ Add, View, Update and Delete Courses
- ✅ PostgreSQL Database Integration
- ✅ Responsive User Interface

## Tech Stack

![Java](https://img.shields.io/badge/Java-ED8B00?style=for-the-badge&logo=openjdk&logoColor=white)
![Spring Boot](https://img.shields.io/badge/Spring_Boot-6DB33F?style=for-the-badge&logo=springboot&logoColor=white)
![Spring Security](https://img.shields.io/badge/Spring_Security-6DB33F?style=for-the-badge&logo=springsecurity&logoColor=white)
![Spring MVC](https://img.shields.io/badge/Spring_MVC-6DB33F?style=for-the-badge)
![Spring Data JPA](https://img.shields.io/badge/Spring_Data_JPA-6DB33F?style=for-the-badge)
![Hibernate](https://img.shields.io/badge/Hibernate-59666C?style=for-the-badge&logo=hibernate&logoColor=white)
![JSP](https://img.shields.io/badge/JSP-007396?style=for-the-badge)
![PostgreSQL](https://img.shields.io/badge/PostgreSQL-316192?style=for-the-badge&logo=postgresql&logoColor=white)
![Maven](https://img.shields.io/badge/Maven-C71A36?style=for-the-badge&logo=apachemaven&logoColor=white)
![Bootstrap](https://img.shields.io/badge/Bootstrap-563D7C?style=for-the-badge&logo=bootstrap&logoColor=white)
![Git](https://img.shields.io/badge/Git-F05032?style=for-the-badge&logo=git&logoColor=white)
![GitHub](https://img.shields.io/badge/GitHub-181717?style=for-the-badge&logo=github&logoColor=white)

## Project Structure

```text
src
├── main
│   ├── java
│   │   ├── controller
│   │   ├── service
│   │   ├── repository
│   │   ├── entity
│   │   └── config
│   ├── resources
│   └── webapp
│       └── WEB-INF
│           └── views
```

## Screenshots

### Register Page
<img width="1918" height="891" alt="register-page" src="https://github.com/user-attachments/assets/17aae4c9-2599-49a3-ab05-1db7b583767b" />
### Login Page
<img width="1915" height="906" alt="login-page" src="https://github.com/user-attachments/assets/9ee8e176-214c-4d5f-8f71-de6db88cdd45" />
### Dashboard
<img width="1917" height="906" alt="dashboard" src="https://github.com/user-attachments/assets/06bd8f12-8ca9-4c92-b73c-d234d3353fe2" />
### Add Student
<img width="1896" height="906" alt="add-new-student" src="https://github.com/user-attachments/assets/5075fef3-0bf4-4fec-a198-f87e63c008b1" />
### Student List
<img width="1918" height="902" alt="student-list" src="https://github.com/user-attachments/assets/b222667d-5712-4ee6-b5cd-cc87e572bfa9" />
### Add Course
<img width="1917" height="908" alt="add-new-course" src="https://github.com/user-attachments/assets/24d6bce8-6884-4d6e-9324-6d640e19e35f" />
### Course List
<img width="1918" height="900" alt="course-list" src="https://github.com/user-attachments/assets/4e3588a3-9a5f-4227-bacd-815c4863f630" />

## Security Features

- User authentication using Spring Security
- Password encryption using BCrypt
- Session-based authentication
- Protected routes and authorization

## Key Learnings

- Spring Security Authentication
- MVC Architecture
- JPA & Hibernate ORM
- PostgreSQL Integration
- CRUD Operations with Spring Boot

## Installation & Setup

### Clone the Repository

```bash
git clone https://github.com/akashtayde212-glitch/Student-Management.git
```

### Configure Database

Update the `application.properties` file with your PostgreSQL credentials.

```properties
spring.datasource.url=jdbc:postgresql://localhost:5432/student_db
spring.datasource.username=your_username
spring.datasource.password=your_password
```

### Run the Application

```bash
mvn spring-boot:run
```

Open your browser and visit:

```text
http://localhost:8080
```

## Author

**Akash Tayade**

Java | Spring Boot Developer

GitHub: [akashtayde212-glitch](https://github.com/akashtayde212-glitch)
