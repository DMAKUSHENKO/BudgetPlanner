#!/bin/bash

# Скрипт для сборки проекта BudgetPlanner
# Запустите этот скрипт после открытия проекта в Xcode

echo "🚀 Сборка проекта BudgetPlanner..."

# Проверяем наличие Xcode
if ! command -v xcodebuild &> /dev/null; then
    echo "❌ Xcode не найден. Пожалуйста, установите Xcode из App Store."
    exit 1
fi

# Проверяем наличие проекта
if [ ! -f "BudgetPlanner.xcodeproj/project.pbxproj" ]; then
    echo "❌ Файл проекта не найден."
    exit 1
fi

# Собираем проект
echo "📦 Сборка проекта..."
xcodebuild -project BudgetPlanner.xcodeproj \
           -scheme BudgetPlanner \
           -destination 'platform=iOS Simulator,name=iPhone 15' \
           build

if [ $? -eq 0 ]; then
    echo "✅ Проект успешно собран!"
    echo "🎉 Теперь вы можете запустить приложение в симуляторе."
else
    echo "❌ Ошибка при сборке проекта."
    exit 1
fi
