#!/bin/bash

# Скрипт для проверки готовности проекта BudgetPlanner

echo "🔍 Проверка проекта BudgetPlanner..."
echo "=================================="

# Проверяем наличие основных файлов
echo "📁 Проверка структуры проекта..."

files=(
    "BudgetPlannerApp.swift"
    "ContentView.swift"
    "Models/CategoryType.swift"
    "Models/CategoryModel.swift"
    "Models/UserProfileModel.swift"
    "Models/BudgetAllocationModel.swift"
    "Models/BudgetPlanModel.swift"
    "ViewModels/DashboardViewModel.swift"
    "Views/DashboardView.swift"
    "Services/AllocationService.swift"
    "Persistence/PersistenceController.swift"
    "BudgetPlanner.xcdatamodeld/Contents"
    "BudgetPlanner.xcodeproj/project.pbxproj"
)

missing_files=0
for file in "${files[@]}"; do
    if [ -f "$file" ]; then
        echo "✅ $file"
    else
        echo "❌ $file - ОТСУТСТВУЕТ"
        missing_files=$((missing_files + 1))
    fi
done

echo ""
echo "📊 Результат проверки:"
if [ $missing_files -eq 0 ]; then
    echo "✅ Все файлы на месте!"
else
    echo "❌ Отсутствует $missing_files файлов"
fi

echo ""
echo "🔧 Проверка зависимостей..."

# Проверяем Xcode
if command -v xcodebuild &> /dev/null; then
    echo "✅ Xcode найден"
else
    echo "❌ Xcode не найден - установите из App Store"
fi

# Проверяем Swift
if command -v swift &> /dev/null; then
    echo "✅ Swift найден"
else
    echo "❌ Swift не найден - установите Xcode"
fi

echo ""
echo "🚀 Готовность к запуску:"
if [ $missing_files -eq 0 ] && command -v xcodebuild &> /dev/null; then
    echo "✅ Проект готов к запуску!"
    echo ""
    echo "📋 Следующие шаги:"
    echo "1. Откройте проект в Xcode: open BudgetPlanner.xcodeproj"
    echo "2. Выберите симулятор iPhone"
    echo "3. Нажмите Cmd+R для запуска"
else
    echo "❌ Проект не готов к запуску"
    echo "📋 Исправьте ошибки выше и повторите проверку"
fi

echo ""
echo "📖 Подробная инструкция: ЗАПУСК_ПРОЕКТА.md"
