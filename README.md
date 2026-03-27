# OpenClaw Memory Template

Шаблон рабочего пространства для команды AI-агентов в OpenClaw. Рекомендованная архитектура памяти от [Edge Lab](https://platform.edgelab.su).

## Быстрый старт

```bash
# Клонировать шаблон
git clone https://github.com/qwwiwi/openclaw-memory-template.git ~/.openclaw-lab

# Отредактировать файлы под себя
nano ~/.openclaw-lab/workspaces/jarvis/SOUL.md
nano ~/.openclaw-lab/workspaces/jarvis/USER.md
```

Готово. Агент при старте прочитает файлы и «вспомнит» контекст.

## Структура

```
~/.openclaw-lab/
├── config/                    ← конфигурация OpenClaw
│   ├── openclaw.json          ← главный конфиг
│   ├── agents.json5           ← список агентов
│   ├── memory.json5           ← настройки памяти и QMD
│   └── tools.json5            ← общие инструменты
│
├── workspaces/                ← рабочие папки агентов
│   ├── jarvis/                ← координатор
│   │   ├── SOUL.md            ← личность агента
│   │   ├── USER.md            ← профиль хозяина
│   │   ├── AGENTS.md          ← рабочие инструкции
│   │   ├── TOOLS.md           ← доступные инструменты
│   │   ├── MEMORY.md          ← долгосрочная память
│   │   ├── memory/            ← дневники по датам
│   │   ├── skills/            ← навыки
│   │   ├── runbooks/          ← пошаговые инструкции
│   │   └── policies/          ← правила
│   ├── friday/                ← разработчик
│   ├── karen/                 ← контент
│   ├── edith/                 ← DevOps
│   └── homer/                 ← кодер
│
├── shared/                    ← общая память команды
│   ├── state/                 ← задачи, статусы, проекты
│   │   ├── tasks/
│   │   ├── agents/
│   │   ├── claims/
│   │   └── projects/
│   └── mirrors/               ← зеркала для быстрого чтения
│
├── orchestration/             ← программы оркестрации
│   ├── prose/                 ← сценарии работы
│   └── templates/
│
├── qmd/                       ← векторная память (QMD)
│   ├── collections/
│   ├── contexts/
│   └── scripts/
│
├── bin/                       ← скрипты-утилиты
└── secrets/                   ← секреты (в .gitignore)
```

## Файлы личности

Каждый агент имеет одинаковый набор базовых файлов:

| Файл | Что делает | Нужно? |
|------|-----------|--------|
| `SOUL.md` | Личность: имя, характер, стиль, принципы, границы | Обязательно |
| `USER.md` | Профиль хозяина: имя, таймзона, предпочтения | Обязательно |
| `MEMORY.md` | Долгосрочная память: факты, решения, архитектура | Обязательно |
| `AGENTS.md` | Рабочие инструкции: маршрутизация, правила | Рекомендуется |
| `TOOLS.md` | Доступные инструменты: серверы, CLI, API | Рекомендуется |

**Правило:** OpenClaw автоматически загружает `.md` файлы из корня workspace в system prompt. Агент видит их ДО первого сообщения.

## Как работает память

```
1. Сообщение приходит в Telegram / Discord / Signal
2. OpenClaw определяет какому агенту → Jarvis
3. Загружает .md из корня workspace в system prompt:
   → SOUL.md  – кто я
   → USER.md  – кто хозяин
   → AGENTS.md – как работать
   → TOOLS.md  – что доступно
   → MEMORY.md – что помню
4. Если настроен QMD – ищет релевантный контекст
5. Агент «проснулся» – знает всё. Отвечает.
```

## Дневники (memory/)

Каждый день -- отдельный файл. Это оперативная память:

```
memory/
├── 2026-03-25.md
├── 2026-03-26.md
└── 2026-03-27.md
```

Дневники НЕ загружаются автоматически. Агент читает их сам когда нужно.

## QMD – векторная память

Когда файлов памяти больше 50, подключайте QMD:

```bash
# Проверить статус
qmd status

# Добавить папку для индексации
qmd collection add ~/.openclaw-lab/workspaces/jarvis/memory

# Проиндексировать
qmd update && qmd embed

# Поиск по смыслу
qmd query "какие решения по авторизации"
```

Настройки: `config/memory.json5`

## Минимальный старт (1 агент)

Если вам нужен один агент без команды:

```bash
mkdir -p ~/.openclaw/workspace
cp workspaces/jarvis/SOUL.md ~/.openclaw/workspace/
cp workspaces/jarvis/USER.md ~/.openclaw/workspace/
cp workspaces/jarvis/MEMORY.md ~/.openclaw/workspace/

# Отредактировать под себя
nano ~/.openclaw/workspace/SOUL.md
nano ~/.openclaw/workspace/USER.md
```

## Частые ошибки

1. **Слишком большие файлы.** SOUL.md -- максимум 150-200 строк
2. **Дублирование.** Одна информация в SOUL.md и MEMORY.md -- лишние токены
3. **Секреты в файлах.** В TOOLS.md -- пути к ключам, не сами ключи
4. **Логи вместо выводов.** В память идут решения, не сырые логи
5. **Не обновлять память.** Чистите раз в неделю

## Ссылки

- [OpenClaw](https://openclaw.ai) -- платформа для AI-агентов
- [Edge Lab](https://platform.edgelab.su) -- образовательная платформа
- [Урок: Как устроена память](https://platform.edgelab.su/content/detail?id=39)
