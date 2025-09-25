from flask import Blueprint, render_template, request, jsonify, redirect, url_for
from app import db
from app.models import User, Task

main = Blueprint('main', __name__)

@main.route('/health')
def health_check():
    """
    Health check endpoint
    """
    try:
        # Test database connection
        User.query.count()
        return jsonify({
            'status': 'healthy',
            'database': 'connected',
            'message': 'Application is running correctly'
        })
    except Exception as e:
        return jsonify({
            'status': 'unhealthy',
            'database': 'disconnected',
            'error': str(e)
        }), 500

@main.route('/')
def index():
    """
    Main dashboard page
    """
    users = User.query.all()
    tasks = Task.query.all()
    return render_template('index.html', users=users, tasks=tasks)

@main.route('/api/users', methods=['GET', 'POST'])
def users_api():
    """
    API endpoint for users
    """
    if request.method == 'POST':
        data = request.get_json()
        user = User(
            username=data.get('username'),
            email=data.get('email')
        )
        db.session.add(user)
        db.session.commit()
        return jsonify(user.to_dict()), 201
    
    users = User.query.all()
    return jsonify([user.to_dict() for user in users])

@main.route('/api/tasks', methods=['GET', 'POST'])
def tasks_api():
    """
    API endpoint for tasks
    """
    if request.method == 'POST':
        data = request.get_json()
        task = Task(
            title=data.get('title'),
            description=data.get('description'),
            user_id=data.get('user_id')
        )
        db.session.add(task)
        db.session.commit()
        return jsonify(task.to_dict()), 201
    
    tasks = Task.query.all()
    return jsonify([task.to_dict() for task in tasks])

@main.route('/api/tasks/<int:task_id>/complete', methods=['PUT'])
def complete_task(task_id):
    """
    Mark a task as complete
    """
    task = Task.query.get_or_404(task_id)
    task.completed = True
    db.session.commit()
    return jsonify(task.to_dict())

@main.route('/users')
def users_page():
    """
    Users management page
    """
    users = User.query.all()
    return render_template('users.html', users=users)

@main.route('/tasks')
def tasks_page():
    """
    Tasks management page
    """
    tasks = Task.query.all()
    users = User.query.all()
    return render_template('tasks.html', tasks=tasks, users=users)