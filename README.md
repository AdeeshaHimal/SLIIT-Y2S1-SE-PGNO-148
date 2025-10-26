# Movie House Movie Reservation System

A comprehensive web-based movie reservation system built with Spring Boot, JSP, and SQL Server Express.

## Features

### Admin Features
- **User Management**: Create, edit, delete, and view users
- **Movie Management**: Add, edit, delete movies and manage schedules
- **Seat Management**: Configure seat layouts and assign seats to halls
- **Booking Management**: View and manage all bookings
- **Food Management**: Manage food items and orders
- **Feedback Management**: View and manage customer feedback

### Customer Features
- **Movie Browsing**: View available movies with details
- **Seat Selection**: Choose seats for movie showings
- **Booking System**: Book tickets for movies
- **Food Ordering**: Order food and drinks
- **Feedback System**: Submit feedback and reviews

## Technology Stack

- **Backend**: Spring Boot 3.5.6
- **Frontend**: JSP with Tailwind CSS
- **Database**: Microsoft SQL Server Express
- **Security**: Spring Security
- **Build Tool**: Maven

## Project Structure

```
src/main/java/y2s1/pgno148/movie_reservation_system/
├── booking/                 # Booking management module
│   ├── controller/         # Booking controllers
│   ├── dto/               # Data transfer objects
│   ├── models/            # Booking entities
│   ├── repos/             # Repository interfaces
│   └── services/          # Business logic
├── feedback/              # Feedback management module
├── food/                  # Food management module
├── movie/                 # Movie management module
├── seat/                  # Seat management module
└── user/                   # User management module
    ├── configuration/     # Security configuration
    ├── controller/        # User controllers
    ├── model/            # User entities
    ├── repository/        # User repository
    └── service/          # User services
```

## Database Configuration

The system is configured to use Microsoft SQL Server Express:

```properties
spring.datasource.url=jdbc:sqlserver://localhost\\SQLEXPRESS:1433;databaseName=SeProjectPGNO148;encrypt=false;trustServerCertificate=true
spring.datasource.username=sa
spring.datasource.password=148
```

## Getting Started

### Prerequisites
- Java 21
- Maven 3.6+
- Microsoft SQL Server Express
- IDE (IntelliJ IDEA, Eclipse, or VS Code)

### Installation

1. **Clone the repository**
   ```bash
   git clone <repository-url>
   cd movie_reservation_system
   ```

2. **Database Setup**
   - Install Microsoft SQL Server Express
   - Create a database named `SeProjectPGNO148`
   - Update database credentials in `application.properties` if needed

3. **Build and Run**
   ```bash
   mvn clean install
   mvn spring-boot:run
   ```

4. **Access the Application**
   - Open your browser and go to `http://localhost:8080`
   - Register a new account or login with existing credentials

## User Roles

### Admin
- Access: `/admin`
- Can manage all aspects of the system
- Full CRUD operations on all entities

### Customer
- Access: `/customer/movies`
- Can browse movies, book tickets, order food
- Limited to their own bookings and profile

## API Endpoints

### Authentication
- `GET /login` - Login page
- `POST /login` - Process login
- `GET /register` - Registration page
- `POST /register` - Process registration
- `GET /logout` - Logout

### Admin Endpoints
- `GET /admin` - Admin dashboard
- `GET /admin/users` - User management
- `GET /admin/movies` - Movie management
- `GET /admin/seats` - Seat management
- `GET /admin/bookings` - Booking management
- `GET /admin/food` - Food management
- `GET /admin/feedback` - Feedback management

### Customer Endpoints
- `GET /customer/movies` - Browse movies
- `GET /customer/bookings` - View bookings
- `GET /customer/food` - Order food
- `GET /customer/feedback` - Submit feedback
- `GET /customer/profile` - User profile

## Security

The application uses Spring Security for authentication and authorization:
- Role-based access control (ADMIN vs CUSTOMER)
- Session-based authentication
- Password encryption using BCrypt
- CSRF protection disabled for development

## Frontend Theme

The application uses a unified theme with:
- **Color Scheme**: Red (#dc2626) primary color
- **Typography**: Plus Jakarta Sans font family
- **Framework**: Tailwind CSS
- **Icons**: Material Symbols Outlined
- **Responsive Design**: Mobile-first approach

## Development

### Adding New Features
1. Create entity classes in appropriate module
2. Create repository interfaces
3. Implement service classes
4. Create controllers
5. Add JSP pages with unified theme
6. Update navigation menus

### Database Schema
The application uses JPA/Hibernate with automatic schema generation:
```properties
spring.jpa.hibernate.ddl-auto=update
```

## Troubleshooting

### Common Issues

1. **Database Connection Issues**
   - Verify SQL Server Express is running
   - Check database credentials
   - Ensure database exists

2. **Port Already in Use**
   - Change port in `application.properties`
   - Kill existing processes on port 8080

3. **JSP Not Rendering**
   - Check view resolver configuration
   - Verify JSP files are in correct directories

## Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Test thoroughly
5. Submit a pull request

## License

This project is licensed under the MIT License.

## Support

For support and questions, please contact the development team.
