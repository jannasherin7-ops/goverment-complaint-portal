FROM nginxinc/nginx-unprivileged:alpine

COPY index.html /usr/share/nginx/html/index.html

RUN mkdir -p /tmp/nginx && \
    chmod -R 777 /tmp/nginx

EXPOSE 8080

CMD ["nginx", "-g", "daemon off;", "-p", "/tmp/nginx/", "-c", "/etc/nginx/nginx.conf"]
