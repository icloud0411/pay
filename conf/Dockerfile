FROM node:20-alpine AS builder
WORKDIR /app
COPY conf/package*.json ./
COPY conf/tsconfig.json ./
RUN npm install
COPY . .
RUN npm run build

FROM nginx:alpine
RUN apk add --no-cache nodejs npm
COPY --from=builder /app /app
COPY conf/nginx.conf /etc/nginx/nginx.conf
COPY conf/start.sh /start.sh
RUN chmod +x /start.sh
EXPOSE 80
CMD ["/start.sh"]
