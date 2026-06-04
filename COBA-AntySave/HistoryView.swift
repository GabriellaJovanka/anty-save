import SwiftUI

struct HistoryView: View {
    @State private var showSettings = false
    @State private var filterIndex  = 0   // 0=Semua, 1=Wallet, 2=Kategori
    @State private var searchText   = ""

    private let filters = ["Semua", "Wallet", "Kategori"]

    // Grouped transaction data matching the design
    private let groups: [(label: String, items: [(icon: String, name: String, sub: String, amount: String, isExpense: Bool)], total: String?)] = [
        (
            label: "Hari ini - 04 Feb 2026",
            items: [
                ("bag.fill",          "Lunch",     "Makanan - 14:30", "- Rp 25.000", true),
                ("dollarsign.square.fill", "Kopi Pagi", "Cash - 08:00",    "- Rp 30.000", true),
            ],
            total: "- Rp 55.000"
        ),
        (
            label: "Kemarin - 02 Feb 2026",
            items: [
                ("bag.fill",          "Bensin", "Transport - 14:30", "- Rp 25.000", true),
                ("dollarsign.square.fill", "Kopi",   "Makanan - 08:00",   "- Rp 30.000", true),
            ],
            total: "- Rp 55.000"
        ),
        (
            label: "30 Jan 2026",
            items: [
                ("wallet.bifold.fill", "Gaji Bulanan Januari", "Gaji", "+ 87,5jt", false),
            ],
            total: "80.000"
        ),
    ]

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
                    ForEach(groups, id: \.label) { group in
                        // Date header
                        Text(group.label)
                            .font(.system(size: 15, weight: .bold))
                            .foregroundColor(.textPrimary)
                            .padding(.horizontal, 16)
                            .padding(.top, 16)
                            .padding(.bottom, 8)

                        VStack(spacing: 0) {
                            ForEach(Array(group.items.enumerated()), id: \.offset) { idx, item in
                                VStack(spacing: 0) {
                                    HStack(spacing: 14) {
                                        Image(systemName: item.icon)
                                            .font(.system(size: 18))
                                            .foregroundColor(.textPrimary)
                                            .frame(width: 28)

                                        VStack(alignment: .leading, spacing: 2) {
                                            Text(item.name)
                                                .font(.system(size: 15, weight: .semibold))
                                                .foregroundColor(.textPrimary)
                                            Text(item.sub)
                                                .font(.system(size: 12))
                                                .foregroundColor(.labelGray)
                                        }

                                        Spacer()

                                        Text(item.amount)
                                            .font(.system(size: 14, weight: .semibold))
                                            .foregroundColor(item.isExpense ? .expenseRed : .incomeGreen)
                                    }
                                    .padding(.horizontal, 16)
                                    .padding(.vertical, 13)

                                    if idx < group.items.count - 1 {
                                        Divider().padding(.leading, 58)
                                    }
                                }
                            }

                            // Total row
                            if let total = group.total {
                                Divider()
                                HStack {
                                    Text("Total")
                                        .font(.system(size: 14))
                                        .foregroundColor(.textPrimary)
                                    Spacer()
                                    Text(total)
                                        .font(.system(size: 14))
                                        .foregroundColor(.textPrimary)
                                }
                                .padding(.horizontal, 16)
                                .padding(.vertical, 12)
                                .background(Color.inputBg)
                            }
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
    HistoryView()
}
