import Foundation

/// Модель распределения бюджета для работы в ViewModels
struct BudgetAllocationModel: Identifiable {
    let id: UUID
    let category: CategoryModel
    let amount: Double
    let budgetPlanId: UUID
    
    /// Форматированная строка суммы
    var formattedAmount: String {
        return formatCurrency(amount, currency: "RUB")
    }
    
    /// Форматирование валюты
    private func formatCurrency(_ amount: Double, currency: String) -> String {
        let formatter = NumberFormatter()
        formatter.numberStyle = .currency
        formatter.currencyCode = currency
        formatter.locale = Locale(identifier: "ru_RU")
        return formatter.string(from: NSNumber(value: amount)) ?? "\(amount) \(currency)"
    }
}

/// Расширение для конвертации из Core Data
extension BudgetAllocationModel {
    init(from allocation: BudgetAllocation) {
        self.id = allocation.id ?? UUID()
        self.category = CategoryModel(from: allocation.category!)
        self.amount = allocation.amount
        self.budgetPlanId = allocation.budgetPlan?.id ?? UUID()
    }
}
