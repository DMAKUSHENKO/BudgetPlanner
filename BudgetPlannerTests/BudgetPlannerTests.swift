import XCTest
@testable import BudgetPlanner

/// Тесты для приложения BudgetPlanner
final class BudgetPlannerTests: XCTestCase {
    
    var allocationService: AllocationService!
    var context: NSManagedObjectContext!
    
    override func setUpWithError() throws {
        // Создаем тестовый контекст Core Data
        let container = NSPersistentContainer(name: "BudgetPlanner")
        container.persistentStoreDescriptions.first?.url = URL(fileURLWithPath: "/dev/null")
        container.loadPersistentStores { _, error in
            if let error = error {
                fatalError("Failed to load store: \(error)")
            }
        }
        
        context = container.viewContext
        allocationService = AllocationService()
    }
    
    override func tearDownWithError() throws {
        allocationService = nil
        context = nil
    }
    
    /// Тест создания профиля пользователя
    func testUserProfileCreation() throws {
        let userProfile = UserProfile(context: context)
        userProfile.id = UUID()
        userProfile.baseSalary = 100000
        userProfile.additionalIncome = 20000
        userProfile.currency = "RUB"
        
        let userProfileModel = UserProfileModel(from: userProfile)
        
        XCTAssertEqual(userProfileModel.baseSalary, 100000)
        XCTAssertEqual(userProfileModel.additionalIncome, 20000)
        XCTAssertEqual(userProfileModel.totalIncome, 120000)
        XCTAssertEqual(userProfileModel.currency, "RUB")
    }
    
    /// Тест создания категории
    func testCategoryCreation() throws {
        let category = Category(context: context)
        category.id = UUID()
        category.name = "Жилье"
        category.type = "mandatory"
        category.percent = 30.0
        category.fixedAmount = 0.0
        category.priority = 1
        category.isLocked = false
        
        let categoryModel = CategoryModel(from: category)
        
        XCTAssertEqual(categoryModel.name, "Жилье")
        XCTAssertEqual(categoryModel.type, .mandatory)
        XCTAssertEqual(categoryModel.percent, 30.0)
        XCTAssertEqual(categoryModel.priority, 1)
        XCTAssertFalse(categoryModel.isLocked)
        XCTAssertTrue(categoryModel.usesPercentage)
        XCTAssertFalse(categoryModel.usesFixedAmount)
    }
    
    /// Тест алгоритма распределения бюджета
    func testBudgetAllocation() throws {
        // Создаем тестовые категории
        let categories = [
            createTestCategory(name: "Жилье", type: .mandatory, percent: 30.0, priority: 1),
            createTestCategory(name: "Еда", type: .mandatory, percent: 20.0, priority: 2),
            createTestCategory(name: "Развлечения", type: .variable, percent: 15.0, priority: 3),
            createTestCategory(name: "Накопления", type: .savings, percent: 20.0, priority: 4)
        ]
        
        let totalIncome = 100000.0
        let allocations = allocationService.allocateBudget(
            totalIncome: totalIncome,
            categories: categories,
            context: context
        )
        
        // Проверяем, что все категории получили распределение
        XCTAssertEqual(allocations.count, 4)
        
        // Проверяем, что общая сумма распределения не превышает доход
        let totalAllocated = allocations.reduce(0) { $0 + $1.amount }
        XCTAssertLessThanOrEqual(totalAllocated, totalIncome)
        
        // Проверяем, что обязательные расходы получили приоритет
        let mandatoryAllocations = allocations.filter { $0.category.isMandatory }
        XCTAssertEqual(mandatoryAllocations.count, 2)
    }
    
    /// Тест создания плана бюджета
    func testBudgetPlanCreation() throws {
        let categories = [
            createTestCategory(name: "Жилье", type: .mandatory, percent: 30.0, priority: 1),
            createTestCategory(name: "Еда", type: .mandatory, percent: 20.0, priority: 2)
        ]
        
        let totalIncome = 100000.0
        let month = Date()
        
        let budgetPlan = allocationService.createBudgetPlan(
            month: month,
            totalIncome: totalIncome,
            categories: categories,
            context: context
        )
        
        XCTAssertEqual(budgetPlan.totalIncome, totalIncome)
        XCTAssertEqual(budgetPlan.allocations.count, 2)
        XCTAssertLessThanOrEqual(budgetPlan.totalAllocated, totalIncome)
    }
    
    /// Вспомогательная функция для создания тестовой категории
    private func createTestCategory(
        name: String,
        type: CategoryType,
        percent: Double,
        priority: Int
    ) -> CategoryModel {
        return CategoryModel(
            id: UUID(),
            name: name,
            type: type,
            percent: percent,
            fixedAmount: 0.0,
            priority: priority,
            isLocked: false
        )
    }
}
