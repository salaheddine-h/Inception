FROM debian:bookworm

RUN apt-get update && apt-get install -y nginx \
    && mkdir -p /var/www/html

COPY conf/server.conf /etc/nginx/nginx.conf

COPY conf/index.html /usr/share/nginx/html/index.html
COPY conf/logo.jpeg /usr/share/nginx/html/logo.jpeg

EXPOSE 8081

CMD ["nginx", "-g", "daemon off;"]
