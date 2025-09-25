import SwiftUI

/// Главный экран приложения с информацией о бюджете
struct DashboardView: View {
    @Environment(\.managedObjectContext) private var viewContext
    @StateObject private var viewModel: DashboardViewModel
    
    init() {
        // Инициализируем ViewModel с контекстом
        let context = PersistenceController.shared.container.viewContext
        _viewModel = StateObject(wrappedValue: DashboardViewModel(context: context))
    }
    
    var body: some View {
        NavigationView {
            ScrollView {
                VStack(spacing: 20) {
                    // Заголовок с общим доходом
                    incomeHeaderView
                    
                    // Круговая диаграмма
                    pieChartView
                    
                    // Список категорий
                    categoriesListView
                    
                    // Кнопки управления
                    actionButtonsView
                }
                .padding()
            }
            .navigationTitle("Планировщик бюджета")
            .refreshable {
                viewModel.loadData()
            }
        }
        .alert("Ошибка", isPresented: .constant(viewModel.errorMessage != nil)) {
            Button("OK") {
                viewModel.errorMessage = nil
            }
        } message: {
            Text(viewModel.errorMessage ?? "")
        }
    }
    
    // MARK: - Заголовок с доходом
    private var incomeHeaderView: some View {
        VStack(spacing: 8) {
            Text("Общий доход")
                .font(.headline)
                .foregroundColor(.secondary)
            
            Text(viewModel.formattedTotalIncome)
                .font(.largeTitle)
                .fontWeight(.bold)
                .foregroundColor(.primary)
            
            if let budgetPlan = viewModel.budgetPlan {
                Text("Остаток: \(viewModel.formattedRemainingAmount)")
                    .font(.subheadline)
                    .foregroundColor(budgetPlan.remainingAmount >= 0 ? .green : .red)
            }
        }
        .padding()
        .background(Color(.systemGray6))
        .cornerRadius(12)
    }
    
    // MARK: - Круговая диаграмма
    private var pieChartView: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Распределение бюджета")
                .font(.headline)
                .padding(.horizontal)
            
            if viewModel.budgetPlan?.allocations.isEmpty == false {
                PieChartView(data: viewModel.getPieChartData())
                    .frame(height: 250)
                    .padding(.horizontal)
            } else {
                Text("Нет данных для отображения")
                    .foregroundColor(.secondary)
                    .frame(height: 250)
                    .frame(maxWidth: .infinity)
                    .background(Color(.systemGray6))
                    .cornerRadius(12)
                    .padding(.horizontal)
            }
        }
    }
    
    // MARK: - Список категорий
    private var categoriesListView: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Категории")
                .font(.headline)
                .padding(.horizontal)
            
            LazyVStack(spacing: 8) {
                ForEach(viewModel.budgetPlan?.allocations ?? []) { allocation in
                    CategoryRowView(allocation: allocation)
                }
            }
            .padding(.horizontal)
        }
    }
    
    // MARK: - Кнопки управления
    private var actionButtonsView: some View {
        HStack(spacing: 16) {
            Button(action: {
                // TODO: Реализовать редактирование категорий
            }) {
                HStack {
                    Image(systemName: "pencil")
                    Text("Редактировать")
                }
                .frame(maxWidth: .infinity)
                .padding()
                .background(Color.blue)
                .foregroundColor(.white)
                .cornerRadius(8)
            }
            
            Button(action: {
                viewModel.recalculateBudget()
            }) {
                HStack {
                    Image(systemName: "arrow.clockwise")
                    Text("Пересчитать")
                }
                .frame(maxWidth: .infinity)
                .padding()
                .background(Color.green)
                .foregroundColor(.white)
                .cornerRadius(8)
            }
        }
        .padding(.horizontal)
    }
}

/// Строка категории в списке
struct CategoryRowView: View {
    let allocation: BudgetAllocationModel
    
    var body: some View {
        HStack {
            // Цветовой индикатор типа категории
            Circle()
                .fill(Color(allocation.category.type.color))
                .frame(width: 12, height: 12)
            
            VStack(alignment: .leading, spacing: 4) {
                Text(allocation.category.name)
                    .font(.headline)
                
                Text(allocation.category.type.displayName)
                    .font(.caption)
                    .foregroundColor(.secondary)
            }
            
            Spacer()
            
            VStack(alignment: .trailing, spacing: 4) {
                Text(allocation.formattedAmount)
                    .font(.headline)
                    .fontWeight(.semibold)
                
                if allocation.category.usesPercentage {
                    Text("\(allocation.category.percent, specifier: "%.1f")%")
                        .font(.caption)
                        .foregroundColor(.secondary)
                }
            }
        }
        .padding()
        .background(Color(.systemGray6))
        .cornerRadius(8)
    }
}

/// Круговая диаграмма
struct PieChartView: View {
    let data: [PieChartData]
    
    var body: some View {
        GeometryReader { geometry in
            let center = CGPoint(x: geometry.size.width / 2, y: geometry.size.height / 2)
            let radius = min(geometry.size.width, geometry.size.height) / 2 - 20
            
            ZStack {
                ForEach(Array(data.enumerated()), id: \.element.id) { index, item in
                    PieSlice(
                        startAngle: startAngle(for: index),
                        endAngle: endAngle(for: index),
                        color: item.color
                    )
                    .position(center)
                }
                
                // Центральный круг с информацией
                Circle()
                    .fill(Color(.systemBackground))
                    .frame(width: radius * 0.6, height: radius * 0.6)
                    .position(center)
                
                VStack {
                    Text("Всего")
                        .font(.caption)
                        .foregroundColor(.secondary)
                    Text(formatCurrency(totalValue))
                        .font(.headline)
                        .fontWeight(.bold)
                }
                .position(center)
            }
        }
    }
    
    private var totalValue: Double {
        data.reduce(0) { $0 + $1.value }
    }
    
    private func startAngle(for index: Int) -> Angle {
        let previousSum = data.prefix(index).reduce(0) { $0 + $1.value }
        return Angle(degrees: (previousSum / totalValue) * 360 - 90)
    }
    
    private func endAngle(for index: Int) -> Angle {
        let sum = data.prefix(index + 1).reduce(0) { $0 + $1.value }
        return Angle(degrees: (sum / totalValue) * 360 - 90)
    }
    
    private func formatCurrency(_ amount: Double) -> String {
        let formatter = NumberFormatter()
        formatter.numberStyle = .currency
        formatter.currencyCode = "RUB"
        formatter.locale = Locale(identifier: "ru_RU")
        return formatter.string(from: NSNumber(value: amount)) ?? "\(amount) ₽"
    }
}

/// Сектор круговой диаграммы
struct PieSlice: View {
    let startAngle: Angle
    let endAngle: Angle
    let color: Color
    
    var body: some View {
        Path { path in
            let center = CGPoint(x: 0, y: 0)
            path.move(to: center)
            path.addArc(
                center: center,
                radius: 1,
                startAngle: startAngle,
                endAngle: endAngle,
                clockwise: false
            )
            path.closeSubpath()
        }
        .fill(color)
        .scaleEffect(100) // Масштабируем для видимости
    }
}

#Preview {
    DashboardView()
        .environment(\.managedObjectContext, PersistenceController.preview.container.viewContext)
}
