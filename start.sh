# #!/bin/bash
# # Startup script for Render deployment
# # Reads PORT from environment variable (set by Render)

# PORT=${PORT:-8000}

# echo "Starting Gunicorn on port $PORT"

# exec gunicorn \
#      --workers 1 \
#      --worker-class uvicorn.workers.UvicornWorker \
#      --bind 0.0.0.0:$PORT \
#      --timeout 900 \
#      --graceful-timeout 120 \
#      --keep-alive 120 \
#      --max-requests 100 \
#      --max-requests-jitter 20 \
#      --threads 1 \
#      --access-logfile - \
#      --error-logfile - \
#      --log-level info \
#      main:app

#!/bin/bash
# Startup script for Hugging Face Spaces deployment
# Hugging Face Spaces sets the PORT environment variable to 7860 by default

# Fallback to 7860 if PORT is not set (HF standard)
#!/bin/bash
# Startup script for Hugging Face Spaces deployment
# Hugging Face Spaces sets the PORT environment variable to 7860 by default

# Navigate to app directory
#!/bin/bash
# Startup script for Hugging Face Spaces deployment
# Hugging Face Spaces sets the PORT environment variable to 7860 by default

# Navigate to app directory
cd /home/user/app || exit 1

# Fallback to 7860 if PORT is not set (HF standard)
PORT=${PORT:-7860}

echo "Starting Gunicorn on port $PORT"

# We use 'exec' so Gunicorn becomes the primary process (PID 1),
# allowing it to receive termination signals properly.
exec gunicorn \
     --workers 1 \
     --worker-class uvicorn.workers.UvicornWorker \
     --bind 0.0.0.0:$PORT \
     --timeout 900 \
     --graceful-timeout 120 \
     --keep-alive 120 \
     --max-requests 100 \
     --max-requests-jitter 20 \
     --threads 1 \
     --access-logfile - \
     --error-logfile - \
     --log-level info \
     main:app