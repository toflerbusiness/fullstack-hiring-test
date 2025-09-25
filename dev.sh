#!/bin/bash

# Development helper script for the hiring test

echo "🚀 Hiring Test Development Helper"
echo "================================="

# Function to check if Docker is running
check_docker() {
    if ! docker info >/dev/null 2>&1; then
        echo "❌ Docker is not running. Please start Docker first."
        exit 1
    fi
    echo "✅ Docker is running"
}

# Function to start the application
start_app() {
    echo "🏗️  Building and starting the application..."
    docker-compose up --build
}

# Function to stop the application
stop_app() {
    echo "🛑 Stopping the application..."
    docker-compose down
}

# Function to reset database
reset_db() {
    echo "🗄️  Resetting database..."
    docker-compose down -v
    echo "Database reset complete. Run 'start' to rebuild."
}

# Function to show logs
show_logs() {
    echo "📋 Showing application logs..."
    docker-compose logs -f
}

# Function to show status
show_status() {
    echo "📊 Application Status:"
    echo "---------------------"
    docker-compose ps
    echo ""
    echo "🌐 Web Application: http://localhost:5000"
    echo "🗄️  MySQL Database: localhost:3306"
    echo "   Username: test_user"
    echo "   Password: test_password"
    echo "   Database: hiring_test_db"
}

# Function to run database shell
db_shell() {
    echo "🐚 Opening MySQL shell..."
    docker-compose exec db mysql -u test_user -ptest_password hiring_test_db
}

# Function to show help
show_help() {
    echo "Usage: ./dev.sh [command]"
    echo ""
    echo "Commands:"
    echo "  start     - Build and start the application"
    echo "  stop      - Stop the application"
    echo "  restart   - Stop and start the application"
    echo "  reset     - Reset database and containers"
    echo "  logs      - Show application logs"
    echo "  status    - Show current status"
    echo "  db        - Open MySQL shell"
    echo "  help      - Show this help message"
    echo ""
    echo "Quick Start:"
    echo "  ./dev.sh start"
    echo "  Open http://localhost:5000 in your browser"
}

# Main script logic
case "${1:-help}" in
    "start")
        check_docker
        start_app
        ;;
    "stop")
        stop_app
        ;;
    "restart")
        check_docker
        stop_app
        start_app
        ;;
    "reset")
        reset_db
        ;;
    "logs")
        show_logs
        ;;
    "status")
        show_status
        ;;
    "db")
        db_shell
        ;;
    "help"|*)
        show_help
        ;;
esac