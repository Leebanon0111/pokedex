# L'image officielle de PHP, avec Apache déjà dedans.
FROM php:8.3-apache

# PDO ne parle à MySQL et MariaDB qu'avec cette extension.
RUN docker-php-ext-install pdo_mysql

# Le projet, dans le dossier servi par Apache.
COPY . /var/www/html/

# Les réglages de la base viennent de variables d'environnement (voir compose.yaml).
COPY config.docker.php /var/www/html/config.php