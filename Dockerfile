# Use a lightweight base image
FROM alpine:latest

# Set the working directory
WORKDIR /app

# Install basic packages
RUN apk update && apk add --no-cache \
    curl \
    wget

# Copy application files (if any)
# COPY . .

# Expose port (example: port 8080)
EXPOSE 8080

# Set environment variables (optional)
ENV APP_NAME="simple-app"
ENV APP_VERSION="1.0.0"

# Create a simple startup command
CMD ["echo", "Hello from Docker! Container is running."] 