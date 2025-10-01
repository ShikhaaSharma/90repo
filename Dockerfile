# Use Ubuntu 24.04 base image
FROM ubuntu:24.04

# Install Apache
RUN apt-get update -y && \
    apt-get install -y apache2 && \
    rm -rf /var/lib/apt/lists/*

# Set working directory
WORKDIR /var/www/html

# Copy your custom website files into container (replace index.html with your own)
COPY index.html /var/www/html/

# Expose port 80 for web traffic
EXPOSE 80

# Run Apache in foreground
CMD ["/usr/sbin/apache2ctl", "-D", "FOREGROUND"]
