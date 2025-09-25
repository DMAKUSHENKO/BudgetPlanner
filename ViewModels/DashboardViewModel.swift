import Foundation
import CoreData
import SwiftUI

/// ViewModel для DashboardView
@MainActor
class DashboardViewModel: ObservableObject {
    @Published var userProfile: UserProfileModel?
    @Published var categories: [CategoryModel] = []
    @Published var budgetPlan: BudgetPlanModel?
    @Published var isLoading = false
    @Published var errorMessage: String?
    
    private let allocationService = AllocationService()
    private let context: NSManagedObjectContext
    
    init(context: NSManagedObjectContext) {
        self.context = context
        loadData()
    }
    
    /// Загрузка данных из Core Data
    func loadData() {
        isLoading = true
        errorMessage = nil
        
        // Загружаем профиль пользователя
        userProfile = allocationService.fetchUserProfile(context: context)
        
        // Загружаем категории
        categories = allocationService.fetchCategories(context: context)
        
        // Загружаем текущий план бюджета
        loadCurrentBudgetPlan()
        
        isLoading = false
    }
    
    /// Загрузка текущего плана бюджета
    private func loadCurrentBudgetPlan() {
        let request: NSFetchRequest<BudgetPlan> = BudgetPlan.fetchRequest()
        request.sortDescriptors = [NSSortDescriptor(keyPath: \BudgetPlan.createdAt, ascending: false)]
        request.fetchLimit = 1
        
        do {
            let budgetPlans = try context.fetch(request)
            if let budgetPlan = budgetPlans.first {
                self.budgetPlan = BudgetPlanModel(from: budgetPlan)
            }
        } catch {
            errorMessage = "Ошибка при загрузке плана бюджета: \(error.localizedDescription)"
        }
    }
    
    /// Пересчет бюджета
    func recalculateBudget() {
        guard let userProfile = userProfile else {
            errorMessage = "Профиль пользователя не найден"
            return
        }
        
        isLoading = true
        errorMessage = nil
        
        // Создаем новый план бюджета
        budgetPlan = allocationService.createBudgetPlan(
            month: Date(),
            totalIncome: userProfile.totalIncome,
            categories: categories,
            context: context
        )
        
        isLoading = false
    }
    
    /// Получение данных для круговой диаграммы
    func getPieChartData() -> [PieChartData] {
        guard let budgetPlan = budgetPlan else { return [] }
        
        return budgetPlan.allocations.map { allocation in
            PieChartData(
                name: allocation.category.name,
                value: allocation.amount,
                color: Color(allocation.category.type.color)
            )
        }
    }
    
    /// Получение отформатированного общего дохода
    var formattedTotalIncome: String {
        return userProfile?.formattedTotalIncome ?? "0 ₽"
    }
    
    /// Получение отформатированного остатка
    var formattedRemainingAmount: String {
        return budgetPlan?.formattedRemainingAmount ?? "0 ₽"
    }
}

/// Данные для круговой диаграммы
struct PieChartData: Identifiable {
    let id = UUID()
    let name: String
    let value: Double
    let color: Color
}
