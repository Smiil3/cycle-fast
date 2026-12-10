FROM php:8.4-apache

ARG APP_VERSION=dev
ENV APP_VERSION=${APP_VERSION}
ENV TZ=Europe/Paris

RUN docker-php-ext-install pdo_mysql

RUN echo 'date.timezone = Europe/Paris' > /usr/local/etc/php/conf.d/app.ini \
 && echo 'session.save_path = "/var/www/data/sessions"' >> /usr/local/etc/php/conf.d/app.ini

COPY www/ /var/www/html/

RUN mv /var/www/html/uploads /opt/seed-uploads \
 && ln -s /var/www/data/uploads /var/www/html/uploads

COPY docker-entrypoint.sh /usr/local/bin/app-entrypoint
RUN chmod +x /usr/local/bin/app-entrypoint

ENTRYPOINT ["app-entrypoint"]
CMD ["apache2-foreground"]
