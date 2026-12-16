#!/bin/sh
sed -i "s/listen 80;/listen ${PORT:-8080};/" /etc/nginx/nginx.conf
PORT=3000 node /app/server.js &
sleep 2
nginx -g 'daemon off;'
