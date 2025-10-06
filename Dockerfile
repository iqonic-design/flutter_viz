# Official PHP image with FPM (suitable for Laravel 10+)
FROM php:8.2-fpm

# Install system dependencies and PHP extensions commonly required by Laravel
RUN apt-get update \
    && apt-get install -y --no-install-recommends \
    git \
    unzip \
    curl \
    libpng-dev \
    libjpeg-dev \
    libwebp-dev \
    libfreetype6-dev \
    libzip-dev \
    libicu-dev \
    libonig-dev \
    && docker-php-ext-configure zip \
    && docker-php-ext-install zip exif \
    && docker-php-ext-enable zip exif \
    && apt-get clean \
    && rm -rf /var/lib/apt/lists/*

RUN curl -sS https://getcomposer.org/installer | php 

RUN mv composer.phar /usr/local/bin/composer

RUN chmod +x /usr/local/bin/composer

WORKDIR /app

COPY . .


RUN composer install --no-dev --optimize-autoloader 
RUN php artisan key:generate 
# RUN php artisan migrate 
# RUN php artisan db:seed

EXPOSE 8000

# Default command
CMD ["php", "artisan", "serve"]

