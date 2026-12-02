# Containerfile for Greek & Math Symbol Library
# Build and run with Podman (drop-in replacement for Docker)

# --- Build stage ---
FROM nginx:alpine AS builder

# Set working directory
WORKDIR /usr/share/nginx/html

# Copy the static web application as index.html
# This overwrites the default nginx index.html so nginx serves your page
COPY src/greek-math-symbols.html index.html

# Expose port 80 for HTTP
EXPOSE 80

# --- Run stage ---
# The builder stage already has everything needed
# Just run nginx to serve the file

FROM nginx:alpine

# Copy from builder
COPY --from=builder /usr/share/nginx/html /usr/share/nginx/html

# Expose port 80
EXPOSE 80

# Start nginx
CMD ["nginx", "-g", "daemon off;"]