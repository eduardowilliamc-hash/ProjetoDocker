FROM debian:bookworm

RUN apt-get update && apt-get install -y \
    nginx \
    libnginx-mod-stream \
    iputils-ping \
    curl \
    && rm -rf /var/lib/apt/lists/*

RUN printf '%s\n' \
    'load_module /usr/lib/nginx/modules/ngx_stream_module.so;' \
    'worker_processes auto;' \
    'events {' \
    '    worker_connections 1024;' \
    '}' \
    'stream {' \
    '    server {' \
    '        listen 8080;' \
    '        proxy_pass webserver:80;' \
    '    }' \
    '}' \
    > /etc/nginx/nginx.conf

EXPOSE 8080

CMD ["nginx", "-g", "daemon off;"]
