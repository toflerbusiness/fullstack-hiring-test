@echo off
REM Development helper script for Windows - Hiring Test

echo 🚀 Hiring Test Development Helper (Windows)
echo =========================================

REM Function to check if Docker is running
:check_docker
docker info >nul 2>&1
if errorlevel 1 (
    echo ❌ Docker is not running or not installed properly
    echo.
    echo Please ensure:
    echo 1. Docker Desktop is installed
    echo 2. Docker Desktop is running
    echo 3. WSL2 is properly configured if using Windows
    echo.
    echo To install Docker Desktop: https://www.docker.com/products/docker-desktop
    pause
    exit /b 1
)
echo ✅ Docker is running

REM Check command line argument
if "%1"=="start" goto start_app
if "%1"=="stop" goto stop_app
if "%1"=="restart" goto restart_app
if "%1"=="reset" goto reset_db
if "%1"=="logs" goto show_logs
if "%1"=="status" goto show_status
if "%1"=="db" goto db_shell
goto show_help

:start_app
echo 🏗️  Building and starting the application...
call :check_docker
docker-compose up --build
goto :eof

:stop_app
echo 🛑 Stopping the application...
docker-compose down
goto :eof

:restart_app
echo 🔄 Restarting the application...
call :check_docker
docker-compose down
docker-compose up --build
goto :eof

:reset_db
echo 🗄️  Resetting database...
docker-compose down -v
echo Database reset complete. Run 'dev.bat start' to rebuild.
goto :eof

:show_logs
echo 📋 Showing application logs...
docker-compose logs -f
goto :eof

:show_status
echo 📊 Application Status:
echo ---------------------
docker-compose ps
echo.
echo 🌐 Web Application: http://localhost:5000
echo 🗄️  MySQL Database: localhost:3306
echo    Username: test_user
echo    Password: test_password  
echo    Database: hiring_test_db
goto :eof

:db_shell
echo 🐚 Opening MySQL shell...
docker-compose exec db mysql -u test_user -ptest_password hiring_test_db
goto :eof

:show_help
echo Usage: dev.bat [command]
echo.
echo Commands:
echo   start     - Build and start the application
echo   stop      - Stop the application  
echo   restart   - Stop and start the application
echo   reset     - Reset database and containers
echo   logs      - Show application logs
echo   status    - Show current status
echo   db        - Open MySQL shell
echo   help      - Show this help message
echo.
echo Quick Start:
echo   dev.bat start
echo   Open http://localhost:5000 in your browser
echo.
echo Docker Troubleshooting:
echo   - Make sure Docker Desktop is installed and running
echo   - On Windows, ensure WSL2 is properly configured
echo   - Try running 'docker --version' to verify installation
goto :eof