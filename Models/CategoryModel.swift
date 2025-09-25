import Foundation

/// Модель категории для работы в ViewModels
struct CategoryModel: Identifiable, Hashable {
    let id: UUID
    let name: String
    let type: CategoryType
    let percent: Double
    let fixedAmount: Double
    let priority: Int
    let isLocked: Bool
    
    /// Вычисляемое свойство для определения, используется ли процент или фиксированная сумма
    var usesPercentage: Bool {
        return fixedAmount == 0.0 && percent > 0.0
    }
    
    /// Вычисляемое свойство для определения, используется ли фиксированная сумма
    var usesFixedAmount: Bool {
        return fixedAmount > 0.0
    }
    
    /// Вычисляемое свойство для определения, является ли категория обязательной
    var isMandatory: Bool {
        return type == .mandatory
    }
    
    /// Вычисляемое свойство для определения, является ли категория накоплениями или инвестициями
    var isSavingsOrInvestment: Bool {
        return type == .savings || type == .investment
    }
}

/// Расширение для конвертации из Core Data
extension CategoryModel {
    init(from category: Category) {
        self.id = category.id ?? UUID()
        self.name = category.name ?? ""
        self.type = CategoryType(rawValue: category.type ?? "variable") ?? .variable
        self.percent = category.percent
        self.fixedAmount = category.fixedAmount
        self.priority = Int(category.priority)
        self.isLocked = category.isLocked
    }
}
