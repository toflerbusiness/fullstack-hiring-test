from flask import Flask
from flask_sqlalchemy import SQLAlchemy
import os
import time
import logging

db = SQLAlchemy()

def create_app():
    app = Flask(__name__, template_folder='templates', static_folder='../static')
    
    # Configuration
    app.config['SECRET_KEY'] = 'your-secret-key-change-this'
    app.config['SQLALCHEMY_DATABASE_URI'] = os.environ.get('DATABASE_URL', 'sqlite:///test.db')
    app.config['SQLALCHEMY_TRACK_MODIFICATIONS'] = False
    app.config['SQLALCHEMY_ENGINE_OPTIONS'] = {
        'pool_pre_ping': True,
        'pool_recycle': 300,
    }
    
    # Configure logging
    logging.basicConfig(level=logging.INFO)
    logger = logging.getLogger(__name__)
    
    # Initialize extensions
    db.init_app(app)
    
    # Register blueprints
    from app.routes import main
    app.register_blueprint(main)
    
    # Create tables with retry logic
    with app.app_context():
        max_retries = 30
        retry_count = 0
        
        while retry_count < max_retries:
            try:
                logger.info(f"Attempting to connect to database (attempt {retry_count + 1}/{max_retries})")
                db.create_all()
                logger.info("Database connection successful and tables created!")
                break
            except Exception as e:
                retry_count += 1
                logger.warning(f"Database connection failed: {e}")
                if retry_count >= max_retries:
                    logger.error("Max retries reached. Could not connect to database.")
                    raise
                logger.info("Retrying in 2 seconds...")
                time.sleep(2)
    
    return app