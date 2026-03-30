FROM php:8.2-cli

RUN apt-get update \
    && apt-get install -y --no-install-recommends \
        procps \
        git \
        unzip \
        zip \
        libicu-dev \
        libonig-dev \
        libpng-dev \
        libxml2-dev \
        libzip-dev \
        default-mysql-client \
    && docker-php-ext-configure intl \
    && docker-php-ext-install \
        bcmath \
        exif \
        intl \
        mbstring \
        pdo_mysql \
        zip \
    && apt-get clean \
    && rm -rf /var/lib/apt/lists/*

COPY --from=composer:2 /usr/bin/composer /usr/bin/composer
COPY docker/app/start.sh /usr/local/bin/start-backend.sh

RUN chmod +x /usr/local/bin/start-backend.sh

WORKDIR /var/www/html
