import SwiftUI

struct HistoryView: View {
    @ObservedObject var transactionStore: TransactionStore
    @State private var showSettings = false
    @State private var filterIndex  = 0   // 0=Semua, 1=Wallet, 2=Kategori
    @State private var searchText   = ""

    private let filters = ["Semua", "Wallet", "Kategori"]

    // Group transactions by date
    private var groupedTransactions: [(label: String, items: [AppTransaction], totalExpense: Double, totalIncome: Double)] {
        let calendar = Calendar.current
        let grouped = Dictionary(grouping: transactionStore.transactions) { tx in
            calendar.startOfDay(for: tx.date)
        }

        let sortedKeys = grouped.keys.sorted(by: >)

        return sortedKeys.map { date in
            let items = grouped[date] ?? []
            let expense = items.filter { $0.type == .expense }.reduce(0) { $0 + $1.amount }
            let income = items.filter { $0.type == .income }.reduce(0) { $0 + $1.amount }

            let formatter = DateFormatter()
            if calendar.isDateInToday(date) {
                formatter.dateFormat = "'Hari ini' - d MMM yyyy"
            } else if calendar.isDateInYesterday(date) {
                formatter.dateFormat = "'Kemarin' - d MMM yyyy"
            } else {
                formatter.dateFormat = "d MMM yyyy"
            }

            return (formatter.string(from: date), items, expense, income)
        }
    }

    var body: some View {
        VStack(spacing: 0) {

            // MARK: Top Bar
            HStack {
                Text("AntySave")
                    .font(.system(size: 26, weight: .bold))
                    .foregroundColor(.textPrimary)
                Spacer()
                HStack(spacing: 10) {
                    CircleIconButton(systemImage: "bell.fill")
                    CircleIconButton(systemImage: "gearshape.fill") {
                        showSettings = true
                    }
                }
            }
            .padding(.horizontal, 16)
            .padding(.vertical, 14)

            // MARK: Filter Chips
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 8) {
                    ForEach(filters.indices, id: \.self) { i in
                        Button { filterIndex = i } label: {
                            Text(filters[i])
                                .font(.system(size: 14, weight: filterIndex == i ? .semibold : .regular))
                                .foregroundColor(filterIndex == i ? .white : .textPrimary)
                                .padding(.horizontal, 18)
                                .padding(.vertical, 8)
                                .background(filterIndex == i ? AnyView(Color.brandPurple) : AnyView(Color.white))
                                .cornerRadius(20)
                                .overlay(
                                    RoundedRectangle(cornerRadius: 20)
                                        .stroke(filterIndex == i ? Color.clear : Color.cardBorder, lineWidth: 1)
                                )
                        }
                    }
                }
                .padding(.horizontal, 16)
                .padding(.vertical, 8)
            }

            // MARK: Search Bar
            HStack(spacing: 10) {
                Image(systemName: "magnifyingglass")
                    .foregroundColor(.labelGray)
                TextField("", text: $searchText)
                    .font(.system(size: 15))
            }
            .padding(.horizontal, 16)
            .padding(.vertical, 12)
            .background(Color.inputBg)
            .cornerRadius(14)
            .padding(.horizontal, 16)
            .padding(.bottom, 8)

            // MARK: Transaction List
            ScrollView(showsIndicators: false) {
                LazyVStack(alignment: .leading, spacing: 0) {
                    ForEach(groupedTransactions, id: \.label) { group in
                        // Date header
                        Text(group.label)
                            .font(.system(size: 15, weight: .bold))
                            .foregroundColor(.textPrimary)
                            .padding(.horizontal, 16)
                            .padding(.top, 16)
                            .padding(.bottom, 8)

                        VStack(spacing: 0) {
                            ForEach(Array(group.items.enumerated()), id: \.element.id) { idx, tx in
                                VStack(spacing: 0) {
                                    HStack(spacing: 14) {
                                        Image(systemName: iconForCategory(tx.category))
                                            .font(.system(size: 18))
                                            .foregroundColor(.textPrimary)
                                            .frame(width: 28)

                                        VStack(alignment: .leading, spacing: 2) {
                                            Text(tx.note.isEmpty ? tx.category : tx.note)
                                                .font(.system(size: 15, weight: .semibold))
                                                .foregroundColor(.textPrimary)
                                            Text("\(tx.category) - \(timeString(from: tx.date))")
                                                .font(.system(size: 12))
                                                .foregroundColor(.labelGray)
                                        }

                                        Spacer()

                                        Text(tx.type == .expense ? "- \(formatRupiah(tx.amount))" : "+ \(formatRupiah(tx.amount))")
                                            .font(.system(size: 14, weight: .semibold))
                                            .foregroundColor(tx.type == .expense ? .expenseRed : .incomeGreen)
                                    }
                                    .padding(.horizontal, 16)
                                    .padding(.vertical, 13)

                                    if idx < group.items.count - 1 {
                                        Divider().padding(.leading, 58)
                                    }
                                }
                            }

                            // Total row
                            Divider()
                            HStack {
                                Text("Total")
                                    .font(.system(size: 14))
                                    .foregroundColor(.textPrimary)
                                Spacer()
                                HStack(spacing: 12) {
                                    Text("- \(formatRupiah(group.totalExpense))")
                                        .font(.system(size: 14))
                                        .foregroundColor(.expenseRed)
                                    Text("+ \(formatRupiah(group.totalIncome))")
                                        .font(.system(size: 14))
                                        .foregroundColor(.incomeGreen)
                                }
                            }
                            .padding(.horizontal, 16)
                            .padding(.vertical, 12)
                            .background(Color.inputBg)
                        }
                        .background(Color.white)
                        .cornerRadius(16)
                        .overlay(RoundedRectangle(cornerRadius: 16).stroke(Color.cardBorder, lineWidth: 1))
                        .padding(.horizontal, 16)
                    }

                    Spacer(minLength: 100)
                }
            }
        }
        .background(Color.white)
        .sheet(isPresented: $showSettings) {
            SettingsView(isLoggedIn: .constant(true))
        }
    }
}

#Preview {
    HistoryView(transactionStore: TransactionStore())
}

// MARK: - Helpers
private func iconForCategory(_ category: String) -> String {
    switch category.lowercased() {
    case "makanan", "makan": return "bag.fill"
    case "transportasi", "transport": return "dollarsign.square.fill"
    case "gaji": return "wallet.bifold.fill"
    case "bonus": return "gift.fill"
    case "investasi": return "chart.line.uptrend.xyaxis"
    case "kesehatan": return "heart.fill"
    case "pendidikan": return "book.fill"
    case "hiburan": return "tv.fill"
    case "belanja": return "cart.fill"
    case "tagihan": return "doc.text.fill"
    default: return "circle.fill"
    }
}

private func timeString(from date: Date) -> String {
    let formatter = DateFormatter()
    formatter.dateFormat = "HH:mm"
    return formatter.string(from: date)
}
