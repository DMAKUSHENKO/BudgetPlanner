import Foundation
import CoreData

/// Сервис для распределения дохода по категориям
class AllocationService {
    
    /// Алгоритм распределения дохода по категориям:
    /// 1. Фиксированные суммы
    /// 2. Обязательные расходы (проценты)
    /// 3. Переменные расходы (проценты)
    /// 4. Распределение остатка по приоритету
    func allocateBudget(
        totalIncome: Double,
        categories: [CategoryModel],
        context: NSManagedObjectContext
    ) -> [BudgetAllocationModel] {
        
        var remainingIncome = totalIncome
        var allocations: [BudgetAllocationModel] = []
        
        // 1. Фиксированные суммы (приоритет 1)
        let fixedAmountCategories = categories.filter { $0.usesFixedAmount }
            .sorted { $0.priority < $1.priority }
        
        for category in fixedAmountCategories {
            let amount = min(category.fixedAmount, remainingIncome)
            if amount > 0 {
                let allocation = BudgetAllocationModel(
                    id: UUID(),
                    category: category,
                    amount: amount,
                    budgetPlanId: UUID()
                )
                allocations.append(allocation)
                remainingIncome -= amount
            }
        }
        
        // 2. Обязательные расходы (проценты)
        let mandatoryCategories = categories.filter { $0.isMandatory && $0.usesPercentage }
            .sorted { $0.priority < $1.priority }
        
        for category in mandatoryCategories {
            let amount = min(totalIncome * category.percent / 100, remainingIncome)
            if amount > 0 {
                let allocation = BudgetAllocationModel(
                    id: UUID(),
                    category: category,
                    amount: amount,
                    budgetPlanId: UUID()
                )
                allocations.append(allocation)
                remainingIncome -= amount
            }
        }
        
        // 3. Переменные расходы (проценты)
        let variableCategories = categories.filter { 
            $0.type == .variable && $0.usesPercentage 
        }.sorted { $0.priority < $1.priority }
        
        for category in variableCategories {
            let amount = min(totalIncome * category.percent / 100, remainingIncome)
            if amount > 0 {
                let allocation = BudgetAllocationModel(
                    id: UUID(),
                    category: category,
                    amount: amount,
                    budgetPlanId: UUID()
                )
                allocations.append(allocation)
                remainingIncome -= amount
            }
        }
        
        // 4. Накопления и инвестиции (проценты)
        let savingsCategories = categories.filter { 
            $0.isSavingsOrInvestment && $0.usesPercentage 
        }.sorted { $0.priority < $1.priority }
        
        for category in savingsCategories {
            let amount = min(totalIncome * category.percent / 100, remainingIncome)
            if amount > 0 {
                let allocation = BudgetAllocationModel(
                    id: UUID(),
                    category: category,
                    amount: amount,
                    budgetPlanId: UUID()
                )
                allocations.append(allocation)
                remainingIncome -= amount
            }
        }
        
        // 5. Распределение остатка по приоритету
        if remainingIncome > 0 {
            let remainingCategories = categories.filter { 
                !allocations.contains { $0.category.id == $0.id }
            }.sorted { $0.priority < $1.priority }
            
            let totalRemainingPriority = remainingCategories.reduce(0) { $0 + $1.priority }
            
            for category in remainingCategories {
                let priorityWeight = Double(category.priority) / Double(totalRemainingPriority)
                let amount = remainingIncome * priorityWeight
                
                if amount > 0 {
                    let allocation = BudgetAllocationModel(
                        id: UUID(),
                        category: category,
                        amount: amount,
                        budgetPlanId: UUID()
                    )
                    allocations.append(allocation)
                }
            }
        }
        
        return allocations
    }
    
    /// Создание нового плана бюджета с распределением
    func createBudgetPlan(
        month: Date,
        totalIncome: Double,
        categories: [CategoryModel],
        context: NSManagedObjectContext
    ) -> BudgetPlanModel {
        
        let budgetPlan = BudgetPlan(context: context)
        budgetPlan.id = UUID()
        budgetPlan.month = month
        budgetPlan.totalIncome = totalIncome
        budgetPlan.createdAt = Date()
        
        let allocations = allocateBudget(
            totalIncome: totalIncome,
            categories: categories,
            context: context
        )
        
        // Создаем BudgetAllocation объекты в Core Data
        for allocation in allocations {
            let budgetAllocation = BudgetAllocation(context: context)
            budgetAllocation.id = allocation.id
            budgetAllocation.amount = allocation.amount
            budgetAllocation.budgetPlan = budgetPlan
            
            // Находим категорию в Core Data
            let categoryRequest: NSFetchRequest<Category> = Category.fetchRequest()
            categoryRequest.predicate = NSPredicate(format: "id == %@", allocation.category.id as CVarArg)
            
            do {
                let categories = try context.fetch(categoryRequest)
                if let category = categories.first {
                    budgetAllocation.category = category
                }
            } catch {
                print("Ошибка при поиске категории: \(error)")
            }
        }
        
        // Сохраняем изменения
        do {
            try context.save()
        } catch {
            print("Ошибка при сохранении плана бюджета: \(error)")
        }
        
        return BudgetPlanModel(from: budgetPlan)
    }
    
    /// Получение всех категорий из Core Data
    func fetchCategories(context: NSManagedObjectContext) -> [CategoryModel] {
        let request: NSFetchRequest<Category> = Category.fetchRequest()
        request.sortDescriptors = [NSSortDescriptor(keyPath: \Category.priority, ascending: true)]
        
        do {
            let categories = try context.fetch(request)
            return categories.map { CategoryModel(from: $0) }
        } catch {
            print("Ошибка при получении категорий: \(error)")
            return []
        }
    }
    
    /// Получение профиля пользователя из Core Data
    func fetchUserProfile(context: NSManagedObjectContext) -> UserProfileModel? {
        let request: NSFetchRequest<UserProfile> = UserProfile.fetchRequest()
        
        do {
            let profiles = try context.fetch(request)
            if let profile = profiles.first {
                return UserProfileModel(from: profile)
            }
        } catch {
            print("Ошибка при получении профиля пользователя: \(error)")
        }
        
        return nil
    }
}
