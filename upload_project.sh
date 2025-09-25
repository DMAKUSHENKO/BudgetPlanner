#!/bin/bash

# Скрипт для загрузки проекта BudgetPlanner на GitHub

echo "🚀 Загрузка проекта BudgetPlanner на GitHub"
echo "=========================================="

# Проверяем статус Git
echo "📊 Проверка статуса Git..."
git status

echo ""
echo "🔗 Для загрузки проекта выполните следующие шаги:"
echo ""

echo "1. 🌐 Убедитесь, что репозиторий создан на GitHub:"
echo "   https://github.com/YOUR_USERNAME/BudgetPlanner"
echo ""

echo "2. 📝 Скопируйте URL вашего репозитория с GitHub"
echo "   (кнопка 'Code' -> HTTPS -> скопируйте URL)"
echo ""

echo "3. 🔧 Выполните команды (замените YOUR_USERNAME на ваш GitHub username):"
echo ""
echo "   # Удаляем старый remote (если есть)"
echo "   git remote remove origin"
echo ""
echo "   # Добавляем правильный URL"
echo "   git remote add origin https://github.com/YOUR_USERNAME/BudgetPlanner.git"
echo ""
echo "   # Загружаем проект"
echo "   git push -u origin main"
echo ""

echo "4. 📦 Альтернативно, загрузите архив через веб-интерфейс:"
echo "   - Откройте ваш репозиторий на GitHub"
echo "   - Нажмите 'uploading an existing file'"
echo "   - Загрузите файл BudgetPlanner.zip"
echo "   - Распакуйте архив в корень репозитория"
echo ""

echo "📋 Информация о проекте:"
echo "• Файлов: $(find . -type f -not -path './.git/*' -not -path './.build/*' | wc -l)"
echo "• Размер: $(du -sh . | cut -f1)"
echo "• Архив: BudgetPlanner.zip ($(du -sh BudgetPlanner.zip | cut -f1))"
echo ""

echo "✅ Готово! Следуйте инструкциям выше"
echo "📖 Подробная инструкция: GITHUB_UPLOAD.md"
