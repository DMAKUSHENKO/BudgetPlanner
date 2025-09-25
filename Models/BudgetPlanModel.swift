import Foundation

/// Модель плана бюджета для работы в ViewModels
struct BudgetPlanModel: Identifiable {
    let id: UUID
    let month: Date
    let totalIncome: Double
    let createdAt: Date
    let allocations: [BudgetAllocationModel]
    
    /// Форматированная строка общего дохода
    var formattedTotalIncome: String {
        return formatCurrency(totalIncome, currency: "RUB")
    }
    
    /// Форматированная строка месяца
    var formattedMonth: String {
        let formatter = DateFormatter()
        formatter.dateFormat = "MMMM yyyy"
        formatter.locale = Locale(identifier: "ru_RU")
        return formatter.string(from: month)
    }
    
    /// Общая сумма распределенных средств
    var totalAllocated: Double {
        return allocations.reduce(0) { $0 + $1.amount }
    }
    
    /// Остаток нераспределенных средств
    var remainingAmount: Double {
        return totalIncome - totalAllocated
    }
    
    /// Форматированная строка остатка
    var formattedRemainingAmount: String {
        return formatCurrency(remainingAmount, currency: "RUB")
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
extension BudgetPlanModel {
    init(from budgetPlan: BudgetPlan) {
        self.id = budgetPlan.id ?? UUID()
        self.month = budgetPlan.month ?? Date()
        self.totalIncome = budgetPlan.totalIncome
        self.createdAt = budgetPlan.createdAt ?? Date()
        self.allocations = (budgetPlan.allocations?.allObjects as? [BudgetAllocation])?.map { BudgetAllocationModel(from: $0) } ?? []
    }
}
