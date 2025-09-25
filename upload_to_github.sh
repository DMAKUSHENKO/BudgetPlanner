#!/bin/bash

# Скрипт для загрузки проекта BudgetPlanner на GitHub

echo "🚀 Загрузка проекта BudgetPlanner на GitHub"
echo "=========================================="

# Проверяем, что мы в Git репозитории
if [ ! -d ".git" ]; then
    echo "❌ Не найден Git репозиторий. Запустите сначала: git init"
    exit 1
fi

# Проверяем статус Git
echo "📊 Проверка статуса Git..."
git status

echo ""
echo "🔗 Для загрузки на GitHub выполните следующие шаги:"
echo ""
echo "1. 🌐 Откройте https://github.com/new в браузере"
echo "2. 📝 Создайте новый репозиторий:"
echo "   - Name: BudgetPlanner"
echo "   - Description: iOS budget planning app built with SwiftUI and Core Data"
echo "   - Visibility: Public (или Private)"
echo "   - НЕ добавляйте README, .gitignore, license"
echo ""
echo "3. 🔗 После создания репозитория выполните команды:"
echo ""
echo "   git remote add origin https://github.com/YOUR_USERNAME/BudgetPlanner.git"
echo "   git branch -M main"
echo "   git push -u origin main"
echo ""
echo "4. 📦 Альтернативно, загрузите архив BudgetPlanner.zip через веб-интерфейс"
echo ""

# Показываем информацию о репозитории
echo "📋 Информация о проекте:"
echo "• Название: BudgetPlanner"
echo "• Описание: iOS приложение для планирования бюджета"
echo "• Технологии: SwiftUI, Core Data, MVVM"
echo "• Файлов: $(find . -type f -not -path './.git/*' -not -path './.build/*' | wc -l)"
echo "• Размер: $(du -sh . | cut -f1)"
echo ""

# Показываем содержимое архива
echo "📁 Содержимое архива BudgetPlanner.zip:"
unzip -l BudgetPlanner.zip | head -20
echo "..."

echo ""
echo "✅ Готово! Следуйте инструкциям выше для загрузки на GitHub"
echo "📖 Подробная инструкция: GITHUB_UPLOAD.md"
