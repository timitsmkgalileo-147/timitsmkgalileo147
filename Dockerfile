FROM php:8.2-apache

# System deps: MySQL PDO, ZIP, Composer, Python 3, OpenCV runtime libs, MySQL client for backup/restore
RUN apt-get update && apt-get install -y --no-install-recommends \
    git unzip zip libzip-dev \
    python3 python3-pip python3-venv \
    libgl1 libglib2.0-0 libgomp1 default-mysql-client \
    && docker-php-ext-install pdo pdo_mysql zip bcmath \
    && a2enmod rewrite headers alias \
    && rm -rf /var/lib/apt/lists/*

# Install Composer
COPY --from=composer:2 /usr/bin/composer /usr/bin/composer

WORKDIR /var/www/html
COPY . /var/www/html

# Install Laravel PHP dependencies
RUN composer install --no-dev --no-interaction --prefer-dist --optimize-autoloader

# Install Python OpenCV YuNet + SFace AI dependencies
RUN python3 -m venv /opt/ai_venv \
    && /opt/ai_venv/bin/pip install --no-cache-dir --upgrade pip \
    && /opt/ai_venv/bin/pip install --no-cache-dir opencv-python-headless flask flask-cors numpy requests

# Ensure writable directories for Laravel cache/sessions/views, avatars & backups
RUN mkdir -p /var/www/html/public/uploads/avatars \
             /var/www/html/storage/backups \
             /var/www/html/storage/framework/cache/data \
             /var/www/html/storage/framework/sessions \
             /var/www/html/storage/framework/views \
             /var/www/html/storage/logs \
             /var/www/html/bootstrap/cache \
    && chown -R www-data:www-data /var/www/html/public/uploads /var/www/html/storage /var/www/html/bootstrap/cache \
    && chmod +x /var/www/html/deploy/start-cloud.sh

COPY deploy/apache-cloud.conf /etc/apache2/sites-available/000-default.conf

ENV PORT=8080
EXPOSE 8080

CMD ["/var/www/html/deploy/start-cloud.sh"]
