FROM composer:2.8.8 AS composer

FROM php:8.2-fpm

COPY --from=composer /usr/bin/composer /usr/bin/composer

# Install some base extensions
RUN apt-get update -y && apt-get install -y libpng-dev
RUN apt-get update && apt-get install -y \
    zlib1g-dev \
    libzip-dev
# Install extensions
RUN docker-php-ext-install pdo_mysql mysqli zip gd

WORKDIR /var/www/html

COPY composer.json .
COPY composer.lock .

RUN composer install --no-dev --no-scripts

COPY . .
RUN composer dumpautoload --optimize

EXPOSE 9000
