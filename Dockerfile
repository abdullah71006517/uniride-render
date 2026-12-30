FROM php:8.2-apache
RUN apt-get update && apt-get install -y unzip && rm -rf /var/lib/apt/lists/*
COPY UniRide_Render.zip /tmp/app.zip
RUN unzip -o /tmp/app.zip -d /var/www/html && rm /tmp/app.zip /var/www/html/Dockerfile && chown -R www-data:www-data /var/www/html && chmod -R 775 /var/www/html
RUN a2enmod rewrite
CMD ["sh","-c","sed -i \"s/Listen 80/Listen ${PORT:-10000}/\" /etc/apache2/ports.conf && sed -i \"s/:80>/:${PORT:-10000}>/\" /etc/apache2/sites-available/000-default.conf && apache2-foreground"]
