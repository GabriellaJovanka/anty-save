import SwiftUI
import Combine

// MARK: - Transaction
struct AppTransaction: Identifiable {
    let id = UUID()
    var type: TransactionType
    var amount: Double
    var category: String
    var wallet: String
    var date: Date
    var note: String

    enum TransactionType: String { case income, expense }
}

// MARK: - Transaction Store (Shared State)
class TransactionStore: ObservableObject {
    @Published var transactions: [AppTransaction] = AppTransaction.samples
}

// MARK: - Wallet
struct WalletItem: Identifiable {
    let id = UUID()
    var name: String
    var type: String
    var balance: Double
}

// MARK: - Category Stat
struct CategoryStat: Identifiable {
    let id = UUID()
    var name: String
    var percentage: Double
    var color: String
}

// MARK: - Monthly Trend
struct MonthlyTrend: Identifiable {
    let id = UUID()
    var month: String
    var income: Double
    var expense: Double
}

// MARK: - Sample Data
extension AppTransaction {
    static let samples: [AppTransaction] = [
        AppTransaction(type: .expense, amount: 25000,  category: "Makanan",   wallet: "Dompet",    date: Date(), note: "Lunch"),
        AppTransaction(type: .expense, amount: 30000,  category: "Makanan",   wallet: "Cash",      date: Date(), note: "Kopi Pagi"),
        AppTransaction(type: .expense, amount: 25000,  category: "Transport", wallet: "Transport", date: Calendar.current.date(byAdding: .day, value: -2, to: Date())!, note: "Bensin"),
        AppTransaction(type: .expense, amount: 30000,  category: "Makanan",   wallet: "Makanan",   date: Calendar.current.date(byAdding: .day, value: -2, to: Date())!, note: "Kopi"),
        AppTransaction(type: .income,  amount: 87500000, category: "Gaji",    wallet: "BCA Utama", date: Calendar.current.date(byAdding: .day, value: -5, to: Date())!, note: "Gaji Bulanan Januari"),
    ]
}

extension WalletItem {
    static let samples: [WalletItem] = [
        WalletItem(name: "Dompet",     type: "Cash",     balance: 1_200_000),
        WalletItem(name: "BCA Utama",  type: "Bank",     balance: 2_500_000),
        WalletItem(name: "Gopay",      type: "E-Wallet", balance: 2_500_000),
        WalletItem(name: "ShoppeePay", type: "E-Wallet", balance: 1_000_000),
    ]
}

extension CategoryStat {
    static let samples: [CategoryStat] = [
        CategoryStat(name: "Makanan",      percentage: 35, color: "#7B6EF6"),
        CategoryStat(name: "Transportasi", percentage: 25, color: "#FF6B6B"),
        CategoryStat(name: "Hiburan",      percentage: 20, color: "#4ECDC4"),
        CategoryStat(name: "Tagihan",      percentage: 15, color: "#FFD93D"),
    ]
}

extension MonthlyTrend {
    static let samples: [MonthlyTrend] = [
        MonthlyTrend(month: "Jan", income: 156, expense: 0),
        MonthlyTrend(month: "Feb", income: 305, expense: 0),
        MonthlyTrend(month: "Mar", income: 237, expense: 0),
        MonthlyTrend(month: "Apr", income: 73,  expense: 0),
        MonthlyTrend(month: "Mei", income: 209, expense: 0),
        MonthlyTrend(month: "Jun", income: 214, expense: 0),
    ]
}

// MARK: - Formatters
func formatRupiah(_ amount: Double, compact: Bool = false) -> String {
    if compact {
        if amount >= 1_000_000 {
            let val = amount / 1_000_000
            return "Rp \(val.clean)jt"
        } else if amount >= 1_000 {
            let val = amount / 1_000
            return "Rp \(val.clean)rb"
        }
    }
    let formatter = NumberFormatter()
    formatter.numberStyle = .decimal
    formatter.groupingSeparator = "."
    formatter.maximumFractionDigits = 0
    let formatted = formatter.string(from: NSNumber(value: amount)) ?? "0"
    return "Rp \(formatted)"
}

extension Double {
    var clean: String {
        return self.truncatingRemainder(dividingBy: 1) == 0
            ? String(format: "%.0f", self)
            : String(self)
    }
}
