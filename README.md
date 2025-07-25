# Rails API Backend

A modern Ruby on Rails API-only application built with authentication, JWT tokens, and RESTful endpoints.

## 🚀 Features

- **Rails 7.2.2** with API-only mode
- **Ruby 3.4.3** for modern Ruby features
- **Devise + JWT** for secure authentication
- **SQLite3** database (development/test)
- **RSpec** for comprehensive testing
- **FactoryBot** for test data generation
- **JSONAPI Serializer** for consistent JSON responses
- **Docker** support for containerization
- **RuboCop** for code quality

## 📋 Requirements

### System Dependencies

- **Ruby 3.4.3** (specified in `.ruby-version`)
- **SQLite3** (for development and testing)
- **Node.js** (for asset compilation if needed)
- **Docker** (optional, for containerized deployment)

### Ruby Gems

Key gems included:
- `rails ~> 7.2.2` - Web framework
- `devise ~> 4.9` - Authentication
- `devise-jwt ~> 0.12.1` - JWT token support
- `bcrypt ~> 3.1.7` - Password hashing
- `rspec-rails ~> 7.1` - Testing framework
- `jsonapi-serializer ~> 2.2` - JSON serialization
- `factory_bot_rails` - Test data factories
- `faker` - Test data generation
- `rubocop-rails-omakase` - Code linting

## 🛠️ Installation & Setup

### 1. Clone and Install Dependencies

```bash
# Navigate to backend directory
cd backend

# Install Ruby dependencies
bundle install
```

### 2. Environment Configuration

Copy the environment variables:

```bash
# The .env file is already configured with development settings
# Key variables:
# - RAILS_ENV=development
# - DEVISE_JWT_SECRET_KEY=your-super-secret-jwt-key-change-this-in-production
# - RAILS_MASTER_KEY=your-rails-master-key-here
```

### 3. Database Setup

```bash
# Create and migrate the database
rails db:create
rails db:migrate

# (Optional) Seed the database with sample data
rails db:seed
```

### 4. Start the Server

```bash
# Start the Rails server
rails server

# The API will be available at http://localhost:3000
```

## 🗄️ Database Schema

### Users Table
- `email` (string, unique, required)
- `encrypted_password` (string, required)
- `reset_password_token` (string, unique)
- `reset_password_sent_at` (datetime)
- `remember_created_at` (datetime)
- `password_digest` (string)

### JWT Denylist Table
- `jti` (string) - JWT token identifier
- `expired_at` (datetime) - Token expiration
- `created_at` (datetime)
- `updated_at` (datetime)

## 🔌 API Endpoints

### Authentication Endpoints

| Method | Endpoint | Description | Parameters |
|--------|----------|-------------|------------|
| `POST` | `/api/v1/signup` | User registration | `email`, `password`, `password_confirmation` |
| `POST` | `/api/v1/login` | User authentication | `email`, `password` |
| `GET` | `/api/v1/me` | Get current user info | Requires JWT token |

### Health Check

| Method | Endpoint | Description |
|--------|----------|-------------|
| `GET` | `/up` | Application health status |

## 🔐 Authentication

This API uses **Devise** with **JWT tokens** for authentication:

1. **Registration**: Users sign up with email and password
2. **Login**: Users authenticate and receive a JWT token
3. **Authorization**: Include JWT token in `Authorization` header:
   ```
   Authorization: Bearer <your-jwt-token>
   ```

## 🧪 Testing

### Running Tests

```bash
# Run all tests
bundle exec rspec

# Run specific test file
bundle exec rspec spec/requests/api/v1/sessions_spec.rb

# Run with coverage (if configured)
bundle exec rspec --format documentation
```

### Test Structure

- `spec/requests/` - API endpoint tests
- `spec/models/` - Model tests
- `spec/factories/` - FactoryBot factories

## 🐳 Docker Support

### Building the Image

```bash
# Build the Docker image
docker build -t rails-api .

# Run the container
docker run -p 3000:3000 -e RAILS_MASTER_KEY=your-key rails-api
```

### Docker Compose (if needed)

Create a `docker-compose.yml` file for local development with database services.

## 🔧 Development

### Code Quality

```bash
# Run RuboCop for code linting
bundle exec rubocop

# Auto-fix RuboCop issues
bundle exec rubocop -a
```

### Database Management

```bash
# Create a new migration
rails generate migration AddFieldToModel

# Run pending migrations
rails db:migrate

# Rollback last migration
rails db:rollback

# Reset database (⚠️ destructive)
rails db:drop db:create db:migrate db:seed
```

### Rails Console

```bash
# Start Rails console
rails console

# Start Rails console in sandbox mode
rails console --sandbox
```

## 🚀 Deployment

### Production Considerations

1. **Database**: Switch from SQLite to PostgreSQL or MySQL
2. **Environment Variables**: Set proper production values
3. **JWT Secret**: Use a strong, unique secret key
4. **Rails Master Key**: Secure the master key
5. **HTTPS**: Enable SSL/TLS
6. **CORS**: Configure CORS for frontend domains

### Environment Variables for Production

```bash
RAILS_ENV=production
RAILS_MASTER_KEY=<your-production-master-key>
DEVISE_JWT_SECRET_KEY=<your-production-jwt-secret>
DATABASE_URL=<your-production-database-url>
```

## 📁 Project Structure

```
backend/
├── app/
│   ├── controllers/
│   │   ├── api/v1/          # API controllers
│   │   └── users/           # User-related controllers
│   ├── models/              # ActiveRecord models
│   └── serializers/         # JSON serializers
├── config/
│   ├── routes.rb            # API routes
│   └── database.yml         # Database configuration
├── db/
│   ├── migrate/             # Database migrations
│   └── schema.rb            # Database schema
├── spec/                    # RSpec tests
├── Dockerfile               # Docker configuration
└── Gemfile                  # Ruby dependencies
```

## 🤝 Contributing

1. Follow the existing code style (RuboCop enforced)
2. Write tests for new features
3. Update documentation as needed
4. Use conventional commit messages

## 📄 License

This project is part of a technical assessment. Please refer to the project requirements for usage guidelines.
