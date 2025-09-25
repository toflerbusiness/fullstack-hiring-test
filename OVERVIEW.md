# Hiring Test Setup - Project Overview

## What Has Been Created

This hiring test scaffolding provides a complete full-stack development environment that candidates can run with a single command. Here's what's included:

### 🏗️ Architecture

**Technology Stack:**
- **Backend**: Python 3.11 + Flask
- **Database**: MySQL 8.0
- **Frontend**: HTML5, CSS3, JavaScript
- **Containerization**: Docker + Docker Compose
- **Development**: Hot reload, logging, debugging

### 📁 Project Structure

```
hiring-test-setup/
├── README.md              # Candidate instructions
├── TASKS.md              # Specific tasks and bugs to fix
├── docker-compose.yml    # Container orchestration
├── Dockerfile           # Python app container
├── requirements.txt     # Python dependencies
├── run.py              # Application entry point
├── dev.sh / dev.bat    # Development helper scripts
├── .gitignore          # Git ignore rules
├── app/                # Flask application
│   ├── __init__.py     # App factory
│   ├── models.py       # Database models (User, Task)
│   ├── routes.py       # API endpoints and views
│   └── templates/      # HTML templates
├── static/             # CSS, JavaScript, images
├── database/           # MySQL initialization
└── README.md          # This file
```

### 🚀 Quick Start for Candidates

1. **Clone and start:**
   ```bash
   git clone <repo-url>
   cd hiring-test-setup
   docker-compose up --build
   ```

2. **Access application:**
   - Web: http://localhost:5000
   - Database: localhost:3306

3. **Development helpers:**
   - Windows: `dev.bat start`
   - Unix/Linux: `./dev.sh start`

### 🎯 What Candidates Will Work With

#### Pre-built Features:
- ✅ User management system
- ✅ Task management system
- ✅ REST API endpoints
- ✅ Responsive web interface
- ✅ Database with sample data
- ✅ Docker environment

#### Their Tasks:
1. **Bug Fixes** (2 issues to identify and fix)
2. **Feature Implementation** (3 new features to build)
3. **Database modifications** (add columns, update queries)
4. **Frontend updates** (forms, displays, styling)

### 🗄️ Database Schema

The application includes these tables:
- `user` - Basic user information
- `task` - Tasks assigned to users
- `project` - Project management (for advanced features)
- `user_project` - Many-to-many relationship

Sample data is automatically loaded for immediate testing.

### 🔧 API Endpoints

- `GET /` - Main dashboard
- `GET /health` - Health check
- `GET,POST /api/users` - User management
- `GET,POST /api/tasks` - Task management
- `PUT /api/tasks/<id>/complete` - Mark task complete
- `GET /users` - User management page
- `GET /tasks` - Task management page

### 🎨 Frontend Features

- Responsive design (mobile-friendly)
- Modern CSS with Grid and Flexbox
- Interactive forms with validation
- AJAX API integration
- Clean, professional styling

### 📋 Evaluation Areas

This setup allows you to evaluate candidates on:

1. **Python/Flask Skills**
   - Understanding of Flask blueprints
   - Database ORM usage (SQLAlchemy)
   - API development
   - Error handling

2. **MySQL/Database Skills**
   - Schema modifications
   - Query optimization
   - Relationship management
   - Data migration

3. **Frontend Skills**
   - HTML/CSS proficiency
   - JavaScript/AJAX
   - Form handling
   - Responsive design

4. **Full-Stack Integration**
   - API design and consumption
   - Data flow understanding
   - User experience considerations

### 🐛 Built-in Issues for Testing

The `TASKS.md` file includes specific bugs and features for candidates to work on:

**Bugs to Fix:**
- Task completion endpoint issue
- User task count display problem

**Features to Implement:**
- Task priority system (database + frontend)
- User dashboard page
- Search and filtering functionality

### 🛠️ Development Experience

**Single Command Setup:**
```bash
docker-compose up --build
```

**Development Tools:**
- Hot reload for code changes
- Detailed logging and debugging
- Database management tools
- Health check endpoint
- Helper scripts for common tasks

### 📊 Monitoring and Debugging

- Application logs via `docker-compose logs`
- Health check at `/health` endpoint
- Database access via helper scripts
- Port forwarding for external tools

## Usage Instructions

### For You (The Interviewer):

1. **Customize Tasks**: Edit `TASKS.md` to add specific bugs or features
2. **Adjust Difficulty**: Modify the complexity based on role level
3. **Set Time Limits**: Typically 2-4 hours depending on scope
4. **Provide Repository**: Push to GitHub and share with candidates

### For Candidates:

1. **Setup**: Single command gets everything running
2. **Explore**: Familiarize themselves with the codebase
3. **Implement**: Work through tasks in `TASKS.md`
4. **Submit**: Commit changes and share repository

## Customization Options

You can easily modify this setup for different roles:

- **Junior Developer**: Focus on single bug fixes and simple features
- **Mid-Level Developer**: Add database design and API development tasks
- **Senior Developer**: Include architecture decisions and performance optimization
- **Full-Stack Focus**: Balance between frontend and backend tasks
- **Specialized Roles**: Emphasize particular technology areas

## Next Steps

1. **Review the setup** by running `docker-compose up --build`
2. **Customize TASKS.md** with your specific requirements
3. **Test the environment** to ensure everything works
4. **Create GitHub repository** and push the code
5. **Share with candidates** along with time expectations

The scaffolding is ready to use and provides a realistic development environment that mirrors actual work scenarios while being contained and manageable for a hiring test.