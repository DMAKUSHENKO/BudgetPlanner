// swift-tools-version: 5.7
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "BudgetPlanner",
    platforms: [
        .iOS(.v16)
    ],
    products: [
        .library(
            name: "BudgetPlanner",
            targets: ["BudgetPlanner"]),
    ],
    dependencies: [
        // Нет внешних зависимостей - используем только встроенные библиотеки iOS
    ],
    targets: [
        .target(
            name: "BudgetPlanner",
            dependencies: []),
        .testTarget(
            name: "BudgetPlannerTests",
            dependencies: ["BudgetPlanner"]),
    ]
)
