import CoreData
import Foundation

/// Контроллер для управления Core Data стеком
struct PersistenceController {
    static let shared = PersistenceController()
    
    static var preview: PersistenceController = {
        let result = PersistenceController(inMemory: true)
        let viewContext = result.container.viewContext
        
        // Создаем тестовые данные для Preview
        let userProfile = UserProfile(context: viewContext)
        userProfile.id = UUID()
        userProfile.baseSalary = 100000
        userProfile.additionalIncome = 20000
        userProfile.currency = "RUB"
        
        // Создаем категории
        let categories = [
            ("Жилье", "mandatory", 30.0, 0.0, 1, false),
            ("Еда", "mandatory", 20.0, 0.0, 2, false),
            ("Транспорт", "mandatory", 10.0, 0.0, 3, false),
            ("Развлечения", "variable", 15.0, 0.0, 4, false),
            ("Накопления", "savings", 20.0, 0.0, 5, false),
            ("Инвестиции", "investment", 5.0, 0.0, 6, false)
        ]
        
        for (name, type, percent, fixedAmount, priority, isLocked) in categories {
            let category = Category(context: viewContext)
            category.id = UUID()
            category.name = name
            category.type = type
            category.percent = percent
            category.fixedAmount = fixedAmount
            category.priority = Int16(priority)
            category.isLocked = isLocked
        }
        
        do {
            try viewContext.save()
        } catch {
            let nsError = error as NSError
            fatalError("Unresolved error \(nsError), \(nsError.userInfo)")
        }
        return result
    }()
    
    let container: NSPersistentContainer
    
    init(inMemory: Bool = false) {
        container = NSPersistentContainer(name: "BudgetPlanner")
        if inMemory {
            container.persistentStoreDescriptions.first!.url = URL(fileURLWithPath: "/dev/null")
        }
        container.loadPersistentStores(completionHandler: { (storeDescription, error) in
            if let error = error as NSError? {
                fatalError("Unresolved error \(error), \(error.userInfo)")
            }
        })
        container.viewContext.automaticallyMergesChangesFromParent = true
    }
}
