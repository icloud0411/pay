#!/bin/sh
sed -i "s/listen 80;/listen ${PORT:-80};/" /etc/nginx/nginx.conf
node /app/server.js &
nginx -g 'daemon off;'
