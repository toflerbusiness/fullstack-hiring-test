#!/bin/bash

# Wait for MySQL to be ready
echo "Waiting for MySQL to be ready..."

max_attempts=30
attempt=0

until mysql -h db -u test_user -ptest_password -e "SELECT 1" >/dev/null 2>&1; do
    attempt=$((attempt + 1))
    if [ $attempt -gt $max_attempts ]; then
        echo "MySQL did not become ready in time"
        exit 1
    fi
    echo "MySQL is not ready yet... attempt $attempt/$max_attempts"
    sleep 2
done

echo "MySQL is ready! Starting Flask application..."

# Start the Flask application
exec python run.py