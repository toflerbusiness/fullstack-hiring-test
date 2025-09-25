# Full-Stack Developer Hiring Test

## Overview
This is a coding test for a full-stack developer position. You'll be working with Python (Flask), MySQL, and frontend technologies (HTML/CSS/JavaScript).

## Prerequisites
- Docker and Docker Compose installed on your machine
- Git installed
- A code editor of your choice

## Quick Start

1. Clone this repository:
```bash
git clone <repository-url>
cd hiring-test-setup
```

2. Start the application with a single command:
```bash
docker-compose up --build
```

3. Open your browser and navigate to:
```
http://localhost:5000
```

You should see the application running!

## What You'll Be Working With

### Technology Stack
- **Backend**: Python 3.11 with Flask
- **Database**: MySQL 8.0
- **Frontend**: HTML, CSS, JavaScript
- **Environment**: Docker containers

### Project Structure
```
hiring-test-setup/
├── app/                    # Flask application
│   ├── __init__.py
│   ├── models.py          # Database models
│   ├── routes.py          # API endpoints
│   └── templates/         # HTML templates
├── static/                # CSS, JS, images
├── database/              # MySQL initialization
├── docker-compose.yml     # Docker services configuration
├── Dockerfile            # Flask app container
├── requirements.txt      # Python dependencies
└── README.md            # This file
```

## Development

### Stopping the Application
```bash
docker-compose down
```

### Viewing Logs
```bash
docker-compose logs -f
```

### Rebuilding After Changes
```bash
docker-compose down
docker-compose up --build
```

### Accessing MySQL Database
The MySQL database is accessible on `localhost:3306` with:
- Username: `test_user`
- Password: `test_password`
- Database: `hiring_test_db`

You can also use the web interface or connect directly:
```bash
docker-compose exec db mysql -u test_user -ptest_password hiring_test_db
```

## Your Tasks

### Bug Fixes
1. **Bug 1**: [To be defined - will involve database query issue]
2. **Bug 2**: [To be defined - will involve frontend display issue]

### Features to Implement
1. **Feature 1**: [To be defined - will involve adding database columns and updating queries]
2. **Feature 2**: [To be defined - will involve frontend functionality]

### Evaluation Criteria
- Code quality and organization
- Problem-solving approach
- Database design understanding
- Frontend implementation skills
- Git commit practices

## Troubleshooting

### Port Already in Use
If port 5000 or 3306 are already in use, you can modify the ports in `docker-compose.yml`.

### Database Connection Issues
The application includes automatic retry logic to wait for MySQL to be ready. You should see messages like:
```
Waiting for database to be ready...
Attempt 1/30: Connecting to db:3306...
✅ Database is ready!
🚀 Starting Flask application...
```

If the connection still fails:
```bash
# Check container status
docker-compose ps

# Check logs
docker-compose logs db
docker-compose logs web
```

### Web Container Starts Before Database
This is handled automatically with health checks and retry logic. The web container will wait up to 60 seconds for MySQL to be ready.

### Need to Reset Database
```bash
docker-compose down -v
docker-compose up --build
```

### Docker Desktop Issues (Windows)
If you see "docker engine not found" errors, see `DOCKER_TROUBLESHOOTING.md` for detailed solutions.

### Quick Health Check
Once running, visit `http://localhost:5000/health` to verify both the web app and database are working correctly.

Good luck with the test!