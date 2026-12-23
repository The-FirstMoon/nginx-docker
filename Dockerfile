FROM ubuntu:latest

RUN apt-get update \
    && apt-get install -y nginx \
    && rm -rf /var/lib/apt/lists/* \
    && rm /etc/nginx/sites-enabled/default

COPY index.html /var/www/mysite/index.html
COPY mysite.conf /etc/nginx/conf.d/mysite.conf

EXPOSE 80

ENTRYPOINT ["nginx", "-g", "daemon off;"]
