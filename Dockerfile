# Use an unprivileged Nginx image
FROM nginxinc/nginx-unprivileged:1.31.7-alpine

# Copy portfolio files
COPY --chown=101:101 . /usr/share/nginx/html

# Run as a non-root user
USER 101

EXPOSE 8080
