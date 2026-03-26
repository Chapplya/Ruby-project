## SheetMaster (Ruby gem)

Это репозиторий с учебным гемом `sheet_master` для работы с табличными данными (таблица/строки/ячейки) и точками интеграции для reader/writer модулей.

### 1) Требования

- Ruby версии `3.2+`
- Bundler (обычно ставится вместе с Ruby)

Если у вас “чистая” система и Ruby/Bundler отсутствуют:
1) Установите Ruby `3.2.x` (например, через `rbenv`, `rvm` или установщик Ruby).
2) После установки проверьте:
   - `ruby -v` (должно показать Ruby 3.2.x)
   - `bundle -v` (должна быть команда Bundler)

### 2) Установка и запуск локально (с нуля)

```bash
# 1. Клонировать репозиторий
git clone <URL_вашего_репозитория>
cd ruby_proj

# 2. Перейти в каталог с гемом
cd sheet_master

# 3. Установить зависимости
# Вариант A (рекомендуется): через bin/setup
./bin/setup

# Вариант B: напрямую
# bundle install

# 4. Запустить тесты
bundle exec rake spec
# или (после bundle install) просто:
# rake spec

# 5. Проверить линтер
bundle exec rubocop

# 6. Запустить интерактивную консоль для игры с гемом
bundle exec bin/console
```

Если при `bundle install` появится ошибка вида `ruby.h not found` (нет ruby-dev / build tools),
нужно установить системные зависимости для сборки расширений (например, `ruby-dev` и `build-essential` для Ubuntu/Debian).

### 3) Примечание по CI

CI для репозитория настроен в `.github/workflows/ci.yml` и прогоняет `rubocop` и `rake spec`.

