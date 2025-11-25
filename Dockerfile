FROM php:8.1-fpm-alpine

# Instalar dependências do sistema
RUN apk add --no-cache \
    git \
    curl \
    libzip-dev \
    libpng-dev \
    jpeg-dev \
    g++ \
    make \
    autoconf \
    mysql-client

# Instalar extensões do PHP
RUN docker-php-ext-install pdo pdo_mysql zip exif pcntl
RUN docker-php-ext-configure gd --with-jpeg
RUN docker-php-ext-install gd

# Instalar Composer
COPY --from=composer:latest /usr/bin/composer /usr/bin/composer

# Configurar permissões
RUN chown -R www-data:www-data /var/www

USER www-data

WORKDIR /var/www

# Expor porta
EXPOSE 9000
