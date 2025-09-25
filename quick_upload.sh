#!/bin/bash

# Быстрая загрузка проекта на GitHub

echo "🚀 Быстрая загрузка BudgetPlanner на GitHub"
echo "=========================================="

# Проверяем, есть ли удаленный репозиторий
if git remote get-url origin >/dev/null 2>&1; then
    echo "📡 Текущий удаленный репозиторий:"
    git remote get-url origin
    echo ""
    read -p "Использовать этот URL? (y/n): " use_current
    if [[ $use_current == "y" || $use_current == "Y" ]]; then
        echo "📤 Загружаем проект..."
        git push -u origin main
        exit $?
    fi
fi

# Запрашиваем URL репозитория
echo "📝 Введите URL вашего GitHub репозитория:"
echo "   Пример: https://github.com/username/BudgetPlanner.git"
read -p "URL: " repo_url

if [[ -z "$repo_url" ]]; then
    echo "❌ URL не введен. Выход."
    exit 1
fi

# Удаляем старый remote и добавляем новый
echo "🔧 Настраиваем удаленный репозиторий..."
git remote remove origin 2>/dev/null
git remote add origin "$repo_url"

# Загружаем проект
echo "📤 Загружаем проект на GitHub..."
git push -u origin main

if [[ $? -eq 0 ]]; then
    echo ""
    echo "🎉 Проект успешно загружен на GitHub!"
    echo "🌐 Откройте: ${repo_url%.git}"
else
    echo ""
    echo "❌ Ошибка при загрузке. Проверьте:"
    echo "   - Правильность URL репозитория"
    echo "   - Наличие репозитория на GitHub"
    echo "   - Права доступа к репозиторию"
    echo ""
    echo "📦 Альтернативно, загрузите BudgetPlanner.zip через веб-интерфейс"
fi
