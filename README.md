# OpenRKN Gateway

OpenWrt-шлюз для OpenWrt x86, превращающий домашний роутер в exit node OpenFlux. Android и Desktop-клиенты подключаются через выбранный транспорт и выходят в интернет через роутер.

Текущая стадия — **M0**: структура репозитория и проверяемый Makefile-каркас. Бизнес-логика не реализована до подтверждения M0. Требования зафиксированы в [SPEC.md](SPEC.md).

## Структура

| Путь | Назначение |
| --- | --- |
| `SPEC.md` | Согласованная спецификация MVP |
| `Makefile` | Проверка структуры, тесты и source archive |
| `openflux/` | Upstream-ядро OpenFlux |
| `patches/openflux/` | Патчи ядра для OpenWrt x86 |
| `files/usr/bin/` | Пользовательский CLI |
| `files/usr/libexec/openrkn-gateway/` | Внутренние модули CLI |
| `files/etc/config/` | UCI-конфигурация |
| `files/etc/init.d/` | procd-сервис |
| `files/etc/uci-defaults/` | Начальная настройка OpenWrt |
| `luci-app-openrkn-gateway/` | Отдельный тонкий LuCI-пакет |
| `scripts/` | Сборочные и обслуживающие скрипты |
| `tests/cli/` | Тесты CLI |
| `tests/health/` | Тесты health-проверок |
| `tests/links/` | Тесты генерации ссылок |
| `tests/m0/` | Проверка структуры M0 |
| `.github/workflows/` | CI |

