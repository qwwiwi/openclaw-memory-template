# OpenClaw Memory Template

Шаблон рабочего пространства для команды AI-агентов в OpenClaw. Рекомендованная архитектура от [Edge Lab](https://platform.edgelab.su).

## Быстрый старт

```bash
# Клонировать шаблон
git clone https://github.com/qwwiwi/openclaw-memory-template.git ~/.openclaw-lab

# Или установить через скрипт
bash ~/.openclaw-lab/bin/install-local.sh ~/.openclaw-lab

# Отредактировать файлы под себя
nano ~/.openclaw-lab/workspaces/jarvis/SOUL.md
nano ~/.openclaw-lab/workspaces/jarvis/USER.md

# Проверить что всё на месте
bash ~/.openclaw-lab/bin/doctor.sh
```

## Архитектура

```
~/.openclaw-lab/
├── config/                          ← конфигурация
│   ├── openclaw.json                ← главный конфиг
│   ├── agents.json5                 ← список агентов и ролей
│   ├── bindings.json5               ← привязки: агент → канал → модель
│   ├── memory.json5                 ← настройки памяти и QMD
│   └── tools.json5                  ← общие инструменты
│
├── workspaces/                      ← рабочие папки агентов
│   ├── jarvis/                      ← координатор
│   │   ├── SOUL.md                  ← личность агента
│   │   ├── USER.md                  ← профиль хозяина
│   │   ├── AGENTS.md                ← рабочие инструкции
│   │   ├── TOOLS.md                 ← доступные инструменты
│   │   ├── MEMORY.md                ← долгосрочная память
│   │   ├── memory/                  ← дневники по датам
│   │   │   └── YYYY-MM-DD.md
│   │   ├── orchestration/           ← программы оркестрации
│   │   │   ├── programs/            ← .prose сценарии
│   │   │   │   ├── research_brief.prose
│   │   │   │   ├── weekly_review.prose
│   │   │   │   └── incident_triage.prose
│   │   │   └── templates/
│   │   ├── shared-state/            ← локальная копия shared state
│   │   │   ├── tasks/
│   │   │   ├── claims/
│   │   │   ├── statuses/
│   │   │   └── projects/
│   │   ├── mirrors/                 ← зеркала для быстрого чтения
│   │   │   ├── tasks/
│   │   │   ├── statuses/
│   │   │   └── projects/
│   │   ├── runbooks/                ← пошаговые инструкции
│   │   ├── policies/                ← правила и ограничения
│   │   └── skills/                  ← навыки агента
│   │
│   ├── friday/                      ← разработчик
│   │   ├── AGENTS.md, SOUL.md, MEMORY.md
│   │   ├── memory/, projects/, decisions/
│   │   ├── experiments/, runbooks/, policies/, skills/
│   │
│   ├── karen/                       ← контент-мейкер
│   │   ├── AGENTS.md, SOUL.md, MEMORY.md
│   │   ├── memory/, style/, drafts/
│   │   ├── runbooks/, policies/, skills/
│   │
│   ├── edith/                       ← DevOps
│   │   ├── AGENTS.md, SOUL.md, MEMORY.md
│   │   ├── memory/, incidents/, experiments/
│   │   ├── runbooks/, policies/, skills/
│   │
│   └── homer/                       ← кодер
│       ├── AGENTS.md, SOUL.md, MEMORY.md
│       ├── memory/, projects/, repos/
│       ├── experiments/, runbooks/, policies/, skills/
│
├── shared/                          ← общая память команды
│   ├── state/                       ← источник правды
│   │   ├── tasks/                   ← задачи
│   │   ├── agents/                  ← статусы агентов
│   │   ├── claims/                  ← блокировки задач
│   │   ├── bulletins/               ← объявления
│   │   └── projects/                ← проекты
│   └── mirrors/                     ← read-only зеркала
│       ├── tasks/
│       ├── agents/
│       ├── bulletins/
│       └── projects/
│
├── orchestration/                   ← глобальные программы
│   ├── prose/                       ← .prose сценарии
│   │   ├── research_brief.prose
│   │   ├── weekly_review.prose
│   │   ├── incident_triage.prose
│   │   └── build_feature.prose
│   ├── routers/                     ← маршрутизация задач
│   └── templates/                   ← шаблоны
│
├── qmd/                             ← векторная память (QMD)
│   ├── collections/                 ← коллекции для индексации
│   ├── contexts/                    ← контексты поиска
│   └── scripts/                     ← скрипты обслуживания
│
├── bin/                             ← утилиты
│   ├── install-local.sh             ← установка шаблона
│   ├── doctor.sh                    ← проверка здоровья
│   ├── mirror-sync.sh              ← синхронизация зеркал
│   ├── qmd-refresh.sh              ← обновление QMD
│   └── daily-rollup.sh             ← сводка по всем агентам
│
└── secrets/                         ← секреты (в .gitignore)
    ├── env/                         ← переменные окружения
    └── tokens/                      ← токены и ключи
```

## Файлы личности

Каждый агент имеет набор `.md` файлов, которые OpenClaw загружает автоматически:

| Файл | Назначение | Обязательно? |
|------|-----------|:------------:|
| `SOUL.md` | Личность: имя, характер, стиль, принципы, границы | Да |
| `USER.md` | Профиль хозяина: имя, таймзона, предпочтения | Да |
| `MEMORY.md` | Долгосрочная память: архитектура, решения, факты | Да |
| `AGENTS.md` | Рабочие инструкции: маршрутизация, правила | Рекомендуется |
| `TOOLS.md` | Инструменты: серверы, CLI, API | Рекомендуется |

## Как работает память

```
Сообщение → OpenClaw → агент (Jarvis)

Автозагрузка при старте:
  SOUL.md   → кто я
  USER.md   → кто хозяин
  AGENTS.md → как работать
  TOOLS.md  → что доступно
  MEMORY.md → что помню

+ QMD (если настроен) → релевантный контекст из memory/
```

## Дневники

```
memory/
├── 2026-03-25.md    ← что было 25 марта
├── 2026-03-26.md    ← что было 26 марта
└── 2026-03-27.md    ← сегодня
```

Дневники НЕ загружаются автоматически. Агент читает их по запросу или через QMD поиск.

## Оркестрация (.prose)

Программы оркестрации описывают сценарии работы команды:

```
orchestration/prose/build_feature.prose:
  1. Jarvis → декомпозиция задачи
  2. Friday → архитектура и план
  3. Homer  → реализация
  4. Friday → code review
  5. Edith  → деплой
  6. Jarvis → уведомление хозяину
```

## Shared State

Общая память команды. Агенты читают и пишут через файлы:

- `shared/state/tasks/` — задачи (JSON/MD файлы)
- `shared/state/agents/` — статусы агентов
- `shared/state/claims/` — кто взял задачу
- `shared/state/bulletins/` — объявления для команды

`shared/mirrors/` — read-only копии для быстрого чтения.

## QMD — векторная память

Когда дневников и файлов памяти больше 50:

```bash
# Обновить индекс
bash bin/qmd-refresh.sh

# Поиск по смыслу
qmd query "какие решения по авторизации"
```

## Утилиты (bin/)

| Скрипт | Что делает |
|--------|-----------|
| `install-local.sh` | Копирует шаблон в нужную директорию |
| `doctor.sh` | Проверяет что все файлы на месте |
| `mirror-sync.sh` | Синхронизирует shared state → mirrors |
| `qmd-refresh.sh` | Обновляет QMD индекс и эмбеддинги |
| `daily-rollup.sh` | Показывает сводку дневников за сегодня |

## Минимальный старт (1 агент)

```bash
mkdir -p ~/.openclaw/workspace
cp workspaces/jarvis/SOUL.md ~/.openclaw/workspace/
cp workspaces/jarvis/USER.md ~/.openclaw/workspace/
cp workspaces/jarvis/MEMORY.md ~/.openclaw/workspace/
nano ~/.openclaw/workspace/SOUL.md
```

## Частые ошибки

1. **Слишком большие файлы** — SOUL.md максимум 150-200 строк
2. **Дублирование** — одни данные в SOUL.md и MEMORY.md = лишние токены
3. **Секреты в файлах** — в TOOLS.md пути к ключам, не сами ключи
4. **Логи вместо выводов** — в память идут решения, не сырые логи
5. **Не обновлять память** — чистите раз в неделю

## Ссылки

- [OpenClaw](https://openclaw.ai) — платформа для AI-агентов
- [Edge Lab](https://platform.edgelab.su) — образовательная платформа
- [Урок: Архитектура и память OpenClaw](https://platform.edgelab.su/content/detail?id=39)
