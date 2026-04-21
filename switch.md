# 🐘 Pro PHP Docker Setup (Multi-Version)

Môi trường dev PHP chạy **nhiều version song song**, tách bạch bằng Docker Compose profiles.

---

## 📂 Cấu trúc

```
.
├── Dockerfile
├── docker-compose.yml
├── Makefile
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

## 🐳 Các version hỗ trợ

| Version | Profile | Port |
|--------|--------|------|
| PHP 7.0 | php70 | ${APP_PORT_70} |
| PHP 7.4 | php74 | ${APP_PORT_74} |
| PHP 8.1 | php81 | ${APP_PORT_81} |
| PHP 8.2 | php82 | ${APP_PORT_82} |
| PHP 8.3 | php83 | ${APP_PORT_83} |

---

## 🚀 Cách chạy

### Chạy 1 version

```bash
docker compose --profile php70 up -d
```

### Chạy nhiều version

```bash
docker compose --profile php70 --profile php82 up -d
```

---

## 🌐 Truy cập

Ví dụ:

- http://localhost:8000 → PHP 7.0
- http://localhost:8001 → PHP 7.4
- http://localhost:8002 → PHP 8.1
- http://localhost:8003 → PHP 8.2
- http://localhost:8004 → PHP 8.3

---

## 🔧 Makefile Commands

```bash
make help
make up
make down
make build
make restart
make logs
make clean
```

---

## 🔥 Workflow

- Code dùng chung (volume)
- Mỗi PHP version là container riêng
- Test đa version cực nhanh

---

## ⚠️ Lưu ý quan trọng

### PHP 7.0 & 7.4

- Đã **EOL (End of Life)**
- Có thể build fail hoặc thiếu extension
- Chỉ nên dùng để test legacy

---

## 🔄 Khi update version

```bash
make build
make restart
```

Nếu lỗi cache:

```bash
docker compose build --no-cache
```

---

## 💡 Tips

- Dùng profile để bật/tắt version
- Có thể chạy nhiều version cùng lúc
- Không cần rebuild khi switch version

---

## 🧑‍💻 Use cases

- Test compatibility Laravel/FuelPHP
- Debug bug theo version PHP
- Migrate hệ thống cũ → mới

---

## 🧹 Cleanup

```bash
make clean
```

---

## 🚀 Summary

- Multi PHP version (7.0 → 8.3)
- Isolated container
- Flexible config qua `.env`
- Dev cực nhanh

---

Happy coding 😄
