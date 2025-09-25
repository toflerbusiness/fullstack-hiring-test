# Tasks and Instructions for Candidates

## Bug Fixes

### Bug 1: Task Completion API Issue
**Description**: The task completion endpoint has a bug where it doesn't properly update the completion status in the database.

**Location**: Check the `/api/tasks/<id>/complete` endpoint in `app/routes.py`

**Expected Behavior**: When a task is marked as complete, it should:
1. Update the `completed` field to `True`
2. Optionally set a `completed_at` timestamp
3. Return the updated task data

**Current Issue**: [You need to identify and fix the issue]

### Bug 2: User Display Issue
**Description**: On the Users page, the task count for each user is not displaying correctly.

**Location**: Check the user display logic in `app/templates/users.html` and related database queries

**Expected Behavior**: Should show the correct number of tasks assigned to each user

**Current Issue**: [You need to identify and fix the issue]

## Features to Implement

### Feature 1: Task Priority System
**Requirements**:
1. Add a `priority` column to the `task` table (values: 'low', 'medium', 'high')
2. Update the Task model in `app/models.py` to include the priority field
3. Modify the task creation form to include priority selection
4. Update the tasks list to display and sort by priority
5. Add appropriate CSS styling for different priority levels

**Database Migration**:
```sql
ALTER TABLE task ADD COLUMN priority ENUM('low', 'medium', 'high') DEFAULT 'medium';
```

**Frontend Requirements**:
- Add priority dropdown to the "Add Task" form
- Display priority badges in the tasks table
- Sort tasks by priority (high → medium → low)
- Add color coding: high=red, medium=yellow, low=green

### Feature 2: User Dashboard
**Requirements**:
1. Create a new route `/dashboard/<user_id>` 
2. Create a new template `user_dashboard.html`
3. Display user-specific information:
   - User details
   - Tasks assigned to the user (with filtering by completion status)
   - Task completion statistics
   - Recent activity

**Features to include**:
- Filter tasks by completed/pending
- Show completion percentage
- List of recent tasks (last 7 days)
- Quick action buttons (mark task complete, add new task)

### Feature 3: Search and Filter
**Requirements**:
1. Add search functionality to the tasks page
2. Implement filtering by:
   - Completion status
   - Assigned user
   - Priority (after implementing Feature 1)
   - Date range

**Implementation**:
- Add search input field on tasks page
- Implement AJAX search functionality
- Add filter dropdowns
- Update the API endpoints to support query parameters

## Bonus Challenges

### Advanced Feature: Task Dependencies
- Allow tasks to have dependencies on other tasks
- A task cannot be completed until all its dependencies are completed
- Update the UI to show dependency relationships

### Performance Optimization
- Add database indexes for better query performance
- Implement pagination for large task lists
- Add caching for frequently accessed data

### API Improvements
- Add proper API error handling and status codes
- Implement API authentication
- Add API documentation using Flask-RESTX or similar

## Evaluation Criteria

### Code Quality (30%)
- Clean, readable code with appropriate comments
- Proper error handling
- Following Python and Flask best practices
- Consistent coding style

### Database Skills (25%)
- Proper database schema design
- Efficient queries
- Understanding of relationships and constraints
- Data migration handling

### Frontend Skills (25%)
- Clean, responsive HTML/CSS
- Proper JavaScript implementation
- User experience considerations
- Cross-browser compatibility

### Problem Solving (20%)
- Ability to identify and fix bugs
- Logical approach to implementing new features
- Understanding of the overall application architecture
- Creative solutions to challenges

## Submission Guidelines

1. **Git Usage**: Make frequent, meaningful commits with clear commit messages
2. **Documentation**: Update this file with any additional notes or instructions
3. **Testing**: Test all functionality thoroughly before submission
4. **Time Management**: Focus on core requirements first, then tackle bonus features if time permits

## Getting Help

If you encounter issues with:
- **Docker setup**: Check Docker and Docker Compose installation
- **Database connections**: Verify MySQL container is running
- **Python dependencies**: Review requirements.txt and virtual environment setup
- **General questions**: Review the README.md file

Good luck with the test! We're looking forward to seeing your implementation.