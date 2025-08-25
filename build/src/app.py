# Flask application for preview deployments
# This application serves as a demo/test application for the preview deployment pipeline
# It demonstrates configuration management and secret handling

from flask import Flask, jsonify
import os

# Initialize Flask application
app = Flask(__name__)

# Default route - serves as the main entry point
@app.route("/")
def home():
    """Main entry point for the application"""
    return "Hello, this is a message from your Python app!"

# Configuration endpoint - demonstrates environment variable and secret handling
@app.route("/config")
def config():
    """
    Configuration endpoint that retrieves and displays various configuration values
    This endpoint demonstrates how the application handles:
    - Environment-specific configuration
    - Sensitive data from environment variables
    - Secrets from AWS Secrets Manager
    """
    # Retrieve sensitive configuration values from environment variables
    # These should be properly secured in production environments
    secret_key = os.getenv("SECRET_KEY")
    db_password = os.getenv("DB_PASSWORD")

    # Retrieve non-sensitive configuration values from environment variables
    # These are typically application configuration settings
    api_base_url = os.getenv("API_BASE_URL")
    log_level = os.getenv("LOG_LEVEL")
    max_connections = os.getenv("MAX_CONNECTIONS")

    # Environment identifier for tracking which preview deployment this is
    env_identifier = os.getenv("ENV_IDENTIFIER")

    # Retrieve sensitive API key from AWS Secrets Manager via External Secrets Operator
    # This demonstrates secure secret management
    api_key = os.getenv("API_KEY")
    
    # Return configuration information as JSON response
    # Note: In production, sensitive values should not be exposed via API
    return jsonify({
        "message": "Config and secrets accessed",
        "SECRET_KEY": secret_key,
        "DB_PASSWORD": db_password,
        "API_BASE_URL": api_base_url,
        "LOG_LEVEL": log_level,
        "MAX_CONNECTIONS": max_connections,
        "ENVIRONMENT": env_identifier,
        "API_KEY_MUCH_SENSITIVE!": api_key  # WARNING: This is for demo purposes only
    })

# Health check endpoint for Kubernetes liveness and readiness probes
@app.route("/health")
def health():
    """
    Health check endpoint used by Kubernetes for monitoring application status
    Returns a simple health status indicating the application is running
    """
    return jsonify({
        "status": "healthy",
        "message": "Application is running successfully"
    }), 200

# Application entry point
if __name__ == "__main__":
    # Run the Flask application on all interfaces (0.0.0.0) on port 5000
    # This allows the application to be accessible from outside the container
    app.run(host="0.0.0.0", port=5000)