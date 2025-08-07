# syntax=docker/dockerfile:1.4

# ---- Builder Stage ----
# Use an image with git to clone the source code. This stage will be discarded.
FROM alpine/git:latest AS builder

WORKDIR /src

# Clone the repository
RUN git clone https://github.com/haffi112/maze-navigation-game .

# ---- Final Stage ----
# Use a lightweight and performant Nginx image to serve the static files.
FROM nginx:stable-alpine

# Copy the static game files from the builder stage to the Nginx web root.
COPY --from=builder /src/ /usr/share/nginx/html/

# Expose port 80 (the default for Nginx)
EXPOSE 80

# The base Nginx image already has a CMD to start the server.
