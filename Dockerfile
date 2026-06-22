FROM php:8.4-apache

# Install common extensions and enable Apache rewrite
RUN apt-get update \
    && apt-get install -y --no-install-recommends zlib1g-dev libzip-dev unzip git libonig-dev curl \
    && docker-php-ext-install pdo pdo_mysql mbstring zip \
    && a2enmod rewrite \
    && rm -rf /var/lib/apt/lists/*

ENV APACHE_DOCUMENT_ROOT=/var/www/html/public

RUN sed -ri 's/AllowOverride None/AllowOverride All/' /etc/apache2/apache2.conf

RUN sed -ri -e 's!/var/www/html!${APACHE_DOCUMENT_ROOT}!g' \
    /etc/apache2/sites-available/*.conf \
    /etc/apache2/apache2.conf \
    /etc/apache2/conf-available/*.conf


# Install Composer
RUN curl -sS https://getcomposer.org/installer | php -- --install-dir=/usr/local/bin --filename=composer \
    && composer --version

WORKDIR /var/www/html

# Copy project files into the image (ownership set to www-data)
COPY . /var/www/html

EXPOSE 80

CMD ["apache2-foreground"]
