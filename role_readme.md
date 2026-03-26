# Что сделал Денис (SheetMaster)

1. Создал фундамент гема `sheet_master` с помощью `bundle gem sheet_master --test=rspec --ci --mit`.
2. Настроил `sheet_master.gemspec` и `Gemfile` для зависимостей разработки (включая `rubocop` и `rubocop-rspec`).
3. Добавил конфигурацию линтинга `RuboCop` (`.rubocop.yml`) и заготовку для CI.
4. Настроил `RSpec` (с корректным `spec_helper.rb` и прохождением тестов).
5. Реализовал базовые классы в `lib/sheet_master`:
   - `version.rb`
   - `errors.rb`
   - `cell.rb`
   - `row.rb`
   - `table.rb`
6. Добавил фабричный метод и точки интеграции `SheetMaster.read`, а также регистрацию `register_reader/register_writer` в `lib/sheet_master.rb`.
7. Добавил GitHub Actions workflow `sheet_master/.github/workflows/ci.yml`, который запускает `rubocop` и `rake spec`.
8. Обновил документацию `sheet_master/README.md` с локальными командами запуска.

## Как запустить локально

```bash
cd sheet_master
bundle install
bundle exec rake spec
bundle exec rubocop
```

