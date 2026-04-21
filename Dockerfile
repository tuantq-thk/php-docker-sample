# Sử dụng PHP CLI nhẹ để chạy built-in server
FROM php:8.2-cli

# Thư mục làm việc trong container
WORKDIR /var/www

# Mở port 8000
EXPOSE 8000

# Chạy PHP built-in server, document root là public/
CMD ["php", "-S", "0.0.0.0:8000", "-t", "public"]