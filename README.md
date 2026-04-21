# 🐘 PHP Docker Setup (Multi-Version + Auto Generate)

Môi trường dev PHP chạy **nhiều version song song**, có thể **auto generate docker-compose + Makefile**, hỗ trợ workflow giống valet.

---

## 📂 Cấu trúc

```
.
├── Dockerfile
├── docker-compose.yml        # auto generate
├── Makefile                  # auto generate + dynamic
├── generate-compose.sh       # generate compose
├── generate-makefile.sh      # generate makefile
├── setup.sh
├── .env
└── public/
    └── index.php
```

---

## ⚙️ Cấu hình (.env)

```env
APP_NAME=my_php_app
CONTAINER_NAME=php_app

APP_PORT_70=8000
APP_PORT_74=8001
APP_PORT_81=8002
APP_PORT_82=8003
APP_PORT_83=8004
```

---

## 🧠 Single Source of Truth

Tất cả version được quản lý tại:

```bash
PHP_VERSIONS=("7.0" "7.4" "8.1" "8.2" "8.3")
```

---

## 🚀 Generate hệ thống

### 1. Cấp quyền

```bash
chmod +x setup.sh
chmod +x generate-compose.sh
chmod +x generate-makefile.sh
```

### 2. Generate

```bash
./generate-compose.sh
./generate-makefile.sh
```

### 3. Run setup

```bash
./setup.sh
```

---

## 🐳 docker-compose.yml

- Tự động tạo service cho mỗi version
- Mỗi version là 1 container riêng
- Dùng `profiles` để bật/tắt

---

## ⚙️ Makefile (Hybrid)

### Static commands

```bash
make up70
make up74
make up81
make up82
make up83
```

### Dynamic command

```bash
make up php=82
make up php=74
```

---

## 🚀 Chạy container

### Chạy 1 version

```bash
make up81
# hoặc
make up php=81
```

### Chạy nhiều version

```bash
docker compose --profile php74 --profile php82 up -d
```

---

## 🌐 Truy cập

| PHP | URL |
|-----|-----|
| 7.0 | http://localhost:8000 |
| 7.4 | http://localhost:8001 |
| 8.1 | http://localhost:8002 |
| 8.2 | http://localhost:8003 |
| 8.3 | http://localhost:8004 |

---

## 🔄 Khi thêm version mới

### 1. Update list

```bash
PHP_VERSIONS=("7.0" "7.4" "8.1" "8.2" "8.3" "8.4")
```

### 2. Generate lại

```bash
./generate-compose.sh
./generate-makefile.sh
```

---

## 🔄 Khi đổi PHP version (single mode cũ)

```bash
make build
make restart
```

Nếu lỗi cache:

```bash
docker compose build --no-cache
```

---

## 🔥 Development Workflow

- Code dùng chung qua volume
- Mỗi version chạy độc lập
- Test đa version cực nhanh
- Không cần rebuild khi switch version (multi mode)

---

## 🐳 Dockerfile

```Dockerfile
ARG PHP_VERSION=8.2
FROM php:${PHP_VERSION}-cli

WORKDIR /var/www

EXPOSE 8000

CMD ["php", "-S", "0.0.0.0:8000", "-t", "public"]
```

---

## ⚠️ Lưu ý

### PHP 7.x

- Đã EOL
- Có thể build fail
- Chỉ dùng cho legacy

---

## 💡 Tips

- Dùng `make up php=82` nhanh nhất
- Dùng profiles để chạy nhiều version
- Không cần sửa docker-compose thủ công

---

## 🧹 Cleanup

```bash
make clean
```

---

## 🚀 Summary

- Multi PHP version (7.0 → 8.3)
- Auto generate config
- Dynamic Makefile
- Scale dễ dàng
- Dev cực nhanh

---

Happy coding 😄
