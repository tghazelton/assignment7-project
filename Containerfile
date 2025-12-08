# Base image
FROM fedora:latest

# Always work as root for setup
USER root

# Install httpd (Apache) and clean up cache
RUN dnf -y install httpd && dnf clean all

# 1) Create /structure as root with permissions 777
RUN mkdir -p /structure && chmod 777 /structure

# 2) 'sync' user already exists in Fedora base image
# 3) Ensure the user 'collin' exists (create only if missing)
RUN id collin || useradd collin

# Create sync-work for user sync and nobody-work for user nobody,
# and set ownership appropriately (user only, not user:group)
RUN mkdir -p /structure/sync-work \
    && chown sync /structure/sync-work \
    && mkdir -p /structure/nobody-work \
    && chown nobody /structure/nobody-work

# 4) Make sure /var/www/html/index.html exists with required text
RUN mkdir -p /var/www/html \
    && echo "Containers are easy!" > /var/www/html/index.html

# 5) Expose port 80
EXPOSE 80

# 6) Run httpd in the foreground when the container starts
ENTRYPOINT ["/usr/sbin/httpd", "-DFOREGROUND"]OUND"]