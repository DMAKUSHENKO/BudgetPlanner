import Foundation

/// Модель профиля пользователя для работы в ViewModels
struct UserProfileModel: Identifiable {
    let id: UUID
    let baseSalary: Double
    let additionalIncome: Double
    let currency: String
    
    /// Общий доход пользователя
    var totalIncome: Double {
        return baseSalary + additionalIncome
    }
    
    /// Форматированная строка общего дохода
    var formattedTotalIncome: String {
        return formatCurrency(totalIncome, currency: currency)
    }
    
    /// Форматированная строка базовой зарплаты
    var formattedBaseSalary: String {
        return formatCurrency(baseSalary, currency: currency)
    }
    
    /// Форматированная строка дополнительного дохода
    var formattedAdditionalIncome: String {
        return formatCurrency(additionalIncome, currency: currency)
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
extension UserProfileModel {
    init(from userProfile: UserProfile) {
        self.id = userProfile.id ?? UUID()
        self.baseSalary = userProfile.baseSalary
        self.additionalIncome = userProfile.additionalIncome
        self.currency = userProfile.currency ?? "RUB"
    }
}
