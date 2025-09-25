# 🚀 Загрузка проекта BudgetPlanner на GitHub

## Шаг 1: Создание репозитория на GitHub

1. **Откройте GitHub.com** в браузере
2. **Войдите в свой аккаунт** (daniilmakusenko@gmail.com)
3. **Нажмите кнопку "New"** или "+" в правом верхнем углу
4. **Заполните форму создания репозитория:**
   - **Repository name:** `BudgetPlanner`
   - **Description:** `iOS budget planning app built with SwiftUI and Core Data`
   - **Visibility:** Public (или Private, если хотите)
   - **НЕ добавляйте** README, .gitignore, license (у нас уже есть)
5. **Нажмите "Create repository"**

## Шаг 2: Подключение локального репозитория

После создания репозитория на GitHub, выполните эти команды в терминале:

```bash
# Добавляем удаленный репозиторий (замените YOUR_USERNAME на ваш GitHub username)
git remote add origin https://github.com/YOUR_USERNAME/BudgetPlanner.git

# Переименовываем ветку в main (если нужно)
git branch -M main

# Отправляем код на GitHub
git push -u origin main
```

## Шаг 3: Проверка загрузки

После выполнения команд:
1. **Обновите страницу** репозитория на GitHub
2. **Убедитесь**, что все файлы загружены
3. **Проверьте**, что README.md отображается корректно

## Альтернативный способ (через веб-интерфейс)

Если у вас проблемы с Git, можете:

1. **Создать репозиторий** на GitHub (как в шаге 1)
2. **Скачать ZIP** проекта:
   ```bash
   # Создаем архив проекта
   zip -r BudgetPlanner.zip . -x "*.git*" "*.DS_Store"
   ```
3. **Загрузить ZIP** через веб-интерфейс GitHub

## Что будет загружено

✅ **Полный iOS проект:**
- SwiftUI приложение с MVVM архитектурой
- Core Data модели и контроллер
- Сервисы для распределения бюджета
- Тесты (Unit и UI тесты)

✅ **Документация:**
- README.md с полным описанием
- Инструкция по запуску
- Скрипты для сборки и проверки

✅ **Демо-версия:**
- HTML-демо для тестирования интерфейса
- Интерактивные элементы

## После загрузки

1. **Добавьте теги** для версий (v1.0.0)
2. **Создайте Issues** для планирования функций
3. **Настройте GitHub Pages** для демо-версии
4. **Добавьте описание** в профиль GitHub

## Полезные ссылки

- [GitHub Docs](https://docs.github.com/)
- [SwiftUI Documentation](https://developer.apple.com/documentation/swiftui/)
- [Core Data Guide](https://developer.apple.com/documentation/coredata/)

---

**Удачной загрузки! 🎉**
