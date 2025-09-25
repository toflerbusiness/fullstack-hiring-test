@echo off
setlocal

echo 🚀 Hiring Test Development Helper
echo =================================

if "%1"=="" goto help
if "%1"=="help" goto help
if "%1"=="start" goto start
if "%1"=="stop" goto stop
if "%1"=="restart" goto restart
if "%1"=="reset" goto reset
if "%1"=="logs" goto logs
if "%1"=="status" goto status
if "%1"=="db" goto db

:help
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
goto end

:start
echo 🏗️  Building and starting the application...
docker-compose up --build
goto end

:stop
echo 🛑 Stopping the application...
docker-compose down
goto end

:restart
echo 🛑 Stopping the application...
docker-compose down
echo 🏗️  Building and starting the application...
docker-compose up --build
goto end

:reset
echo 🗄️  Resetting database...
docker-compose down -v
echo Database reset complete. Run 'dev.bat start' to rebuild.
goto end

:logs
echo 📋 Showing application logs...
docker-compose logs -f
goto end

:status
echo 📊 Application Status:
echo ---------------------
docker-compose ps
echo.
echo 🌐 Web Application: http://localhost:5000
echo 🗄️  MySQL Database: localhost:3306
echo    Username: test_user
echo    Password: test_password
echo    Database: hiring_test_db
goto end

:db
echo 🐚 Opening MySQL shell...
docker-compose exec db mysql -u test_user -ptest_password hiring_test_db
goto end

:end
endlocal