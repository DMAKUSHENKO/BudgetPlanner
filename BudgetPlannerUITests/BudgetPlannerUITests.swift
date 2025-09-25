import XCTest

/// UI тесты для приложения BudgetPlanner
final class BudgetPlannerUITests: XCTestCase {
    
    var app: XCUIApplication!
    
    override func setUpWithError() throws {
        continueAfterFailure = false
        app = XCUIApplication()
        app.launch()
    }
    
    override func tearDownWithError() throws {
        app = nil
    }
    
    /// Тест отображения главного экрана
    func testDashboardDisplay() throws {
        // Проверяем, что приложение запустилось
        XCTAssertTrue(app.navigationBars["Планировщик бюджета"].exists)
        
        // Проверяем наличие элементов интерфейса
        XCTAssertTrue(app.staticTexts["Общий доход"].exists)
        XCTAssertTrue(app.staticTexts["Распределение бюджета"].exists)
        XCTAssertTrue(app.staticTexts["Категории"].exists)
        
        // Проверяем наличие кнопок
        XCTAssertTrue(app.buttons["Редактировать"].exists)
        XCTAssertTrue(app.buttons["Пересчитать"].exists)
    }
    
    /// Тест функциональности кнопки "Пересчитать"
    func testRecalculateButton() throws {
        let recalculateButton = app.buttons["Пересчитать"]
        XCTAssertTrue(recalculateButton.exists)
        
        // Нажимаем кнопку пересчета
        recalculateButton.tap()
        
        // Проверяем, что интерфейс обновился
        // (в реальном приложении здесь можно проверить изменения в данных)
    }
    
    /// Тест отображения списка категорий
    func testCategoriesList() throws {
        // Проверяем, что список категорий отображается
        let categoriesSection = app.staticTexts["Категории"]
        XCTAssertTrue(categoriesSection.exists)
        
        // Проверяем, что есть элементы списка категорий
        // (в реальном приложении здесь можно проверить конкретные категории)
    }
    
    /// Тест отображения круговой диаграммы
    func testPieChart() throws {
        // Проверяем, что секция с диаграммой отображается
        let pieChartSection = app.staticTexts["Распределение бюджета"]
        XCTAssertTrue(pieChartSection.exists)
        
        // Проверяем, что диаграмма отображается
        // (в реальном приложении здесь можно проверить элементы диаграммы)
    }
    
    /// Тест отображения информации о доходе
    func testIncomeDisplay() throws {
        // Проверяем отображение общего дохода
        let incomeSection = app.staticTexts["Общий доход"]
        XCTAssertTrue(incomeSection.exists)
        
        // Проверяем, что есть отображение суммы
        // (в реальном приложении здесь можно проверить конкретные значения)
    }
}
