import Foundation

/// Типы категорий бюджета
enum CategoryType: String, CaseIterable, Identifiable {
    case mandatory = "mandatory"      // Обязательные расходы
    case variable = "variable"        // Переменные расходы
    case savings = "savings"          // Накопления
    case investment = "investment"    // Инвестиции
    
    var id: String { self.rawValue }
    
    /// Локализованное название типа категории
    var displayName: String {
        switch self {
        case .mandatory:
            return "Обязательные"
        case .variable:
            return "Переменные"
        case .savings:
            return "Накопления"
        case .investment:
            return "Инвестиции"
        }
    }
    
    /// Цвет для отображения типа категории
    var color: String {
        switch self {
        case .mandatory:
            return "red"
        case .variable:
            return "orange"
        case .savings:
            return "green"
        case .investment:
            return "blue"
        }
    }
}
