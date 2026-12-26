# OpenRKN Gateway

OpenWrt-шлюз для OpenWrt x86, превращающий домашний роутер в exit node OpenFlux. Android и Desktop-клиенты подключаются через выбранный транспорт и выходят в интернет через роутер.

Текущая стадия — **M0**: структура репозитория и проверяемый Makefile-каркас. Бизнес-логика не реализована до подтверждения M0. Требования зафиксированы в [SPEC.md](SPEC.md).

## Основа

- Upstream-ядро: [OpenFluxTeam/OpenFlux](https://github.com/OpenFluxTeam/OpenFlux).
- Цель сборки: OpenWrt x86_64.
- `openflux/` — размещение исходников выбранной версии upstream-ядра.
- `patches/openflux/` — только патчи интеграции с OpenWrt; логика транспортов не дублируется.
- Exit node по умолчанию работает в `l4` (gVisor, без root); `l3` включается явно.
- Опциональные компоненты: WARP и zapret.
- Вся логика управления находится в CLI и скриптах; LuCI — тонкий UI.

## Требования MVP

- Транспорты: `yandex`, `vyandex`, `boards`, `oneme`, `cupsonline`, `mailru`, `direct`, `script`.
- CLI: запуск exit node, WARP `start/stop/status`, zapret `start/stop/status`, генерация `openflux://` и QR.
- Health: состояние exit node, транспорта и WARP.
- LuCI: статус, выбор транспорта, ссылка/QR, логи и кнопки управления.
- Ограничения: 64 MB RAM, минимальный ipk, секреты `0600`, клиентам закрыт доступ к LAN.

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

## Проверка M0

```sh
make help
make check
make dist
```

`make dist` создаёт `dist/openrkn-gateway-0.1.0.tar.gz`.
