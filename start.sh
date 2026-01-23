#!/bin/bash
# Startup script for Hugging Face Spaces deployment
# Hugging Face Spaces sets the PORT environment variable to 7860 by default

# Navigate to app directory
cd /home/user/app || exit 1

# Fallback to 7860 if PORT is not set (HF standard)
PORT=${PORT:-7860}

echo "Starting Uvicorn on port $PORT"

# We use 'exec' so Uvicorn becomes the primary process (PID 1)
exec uvicorn main:app \
     --host 0.0.0.0 \
     --port "$PORT" \
     --workers 1 \
     --log-level info \
     --timeout-keep-alive 900