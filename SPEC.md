# OpenRKN Gateway (Home Router as OpenFlux Exit Node)

## Цель
Домашний OpenWrt-роутер = exit node OpenFlux. Клиенты (телефон в белых списках,
ноутбук и т.д.) подключаются через выбранный транспорт (Yandex.Docs, Volga,
Board, MAX, Cups, Mail.ru, Direct, script) и выходят в интернет через
домашний роутер.

## Роли
- Exit node (роутер): `openflux --role=exit --mode=l4` (или l3, если есть root
  и хочется скорости) с выбранным транспортом.
- WARP: выходной IP (опционально, если нужен чистый зарубежный выход).
- zapret: обход DPI для WARP/домашнего трафика.
- Клиенты: Android-приложение OpenFlux (VPN/SOCKS5) или Desktop/SOCKS5.

## Что важно
- OpenFlux поддерживает мультитранспортные сессии с failover — можно
  запускать несколько транспортов и переключаться.
- l4-режим exit node не требует root — идеально для OpenWrt.
- l3-режим требует root, но быстрее (если роутер позволяет).
- Ссылка `openflux://` или QR содержит полную конфигурацию клиента.

## MVP
1. CLI: выбор транспорта (yandex, vyandex, boards, oneme, cupsonline, mailru,
   direct, script), запуск exit node в l4 (или l3).
2. CLI: WARP start/stop/status (опционально).
3. CLI: zapret start/stop/status.
4. CLI: генерация `openflux://` ссылки/QR для клиента.
5. Health: exit node жив? транспорт отвечает? WARP жив?
6. LuCI: статус, выбор транспорта, ссылка/QR, логи, кнопки.

## Основа ядра
- Upstream: https://github.com/OpenFluxTeam/OpenFlux
- Целевая платформа: OpenWrt x86 (x86_64).
- Ядро OpenFlux используется как основа; интеграционные изменения хранятся
  отдельно в `patches/openflux/`.
- Логика управления, генерации ссылок, health и WARP/zapret реализуется в CLI
  и скриптах OpenRKN Gateway; LuCI остаётся тонким UI.
