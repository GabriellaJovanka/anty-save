import SwiftUI

struct DashboardView: View {
    @Binding var showAddTransaction: Bool
    @State private var showSettings = false
    @State private var isSaldoHidden = false
    @State private var goToNotifications = false

    private let wallets = WalletItem.samples

    var body: some View {
        NavigationStack {
            ZStack(alignment: .bottomTrailing) {
                ScrollView(showsIndicators: false) {
                    VStack(spacing: 0) {

                        // MARK: Top Bar
                        DashboardTopBar(showSettings: $showSettings, showNotifications: $goToNotifications)

                        Divider()

                        VStack(spacing: 16) {

                            // MARK: Total Saldo Card
                            TotalSaldoCard(isHidden: $isSaldoHidden)
                                .padding(.top, 16)

                            // MARK: Pemasukan & Pengeluaran
                            HStack(spacing: 12) {
                                SummaryCard(
                                    title: "Pemasukan",
                                    subtitle: "Januari 2026",
                                    amount: "Rp 15.75jt",
                                    badge: "+15%",
                                    isPositive: true
                                )
                                SummaryCard(
                                    title: "Pengeluaran",
                                    subtitle: "Januari 2026",
                                    amount: "Rp 4.2jt",
                                    badge: "-5%",
                                    isPositive: false
                                )
                            }

                            // MARK: Wallets Section
                            WalletsSection(wallets: wallets)

                        }
                        .padding(.horizontal, 16)
                        .padding(.bottom, 100)
                    }
                }
                .background(Color.white)

                // FAB
                Button {
                    showAddTransaction = true
                } label: {
                    Image(systemName: "plus")
                        .font(.system(size: 22, weight: .semibold))
                        .foregroundColor(.white)
                        .frame(width: 56, height: 56)
                        .background(Color(.systemGray2))
                        .clipShape(Circle())
                        .shadow(color: Color.black.opacity(0.15), radius: 8, x: 0, y: 4)
                }
                .padding(.trailing, 20)
                .padding(.bottom, 90)
            }
            .navigationDestination(isPresented: $goToNotifications) {
                NotifikasiView()
            }
        }
        .sheet(isPresented: $showSettings) {
            SettingsView(isLoggedIn: .constant(true))
        }
    }
}

// MARK: - Top Bar
struct DashboardTopBar: View {
    @Binding var showSettings: Bool
    @Binding var showNotifications: Bool
    var body: some View {
        HStack {
            Text("AntySave")
                .font(.system(size: 26, weight: .bold))
                .foregroundColor(.textPrimary)
            Spacer()
            HStack(spacing: 10) {
                CircleIconButton(systemImage: "bell.fill") {
                    showNotifications = true
                }
                CircleIconButton(systemImage: "gearshape.fill") {
                    showSettings = true
                }
            }
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 14)
    }
}

// MARK: - Total Saldo Card
struct TotalSaldoCard: View {
    @Binding var isHidden: Bool
    var body: some View {
        ZStack {
            RoundedRectangle(cornerRadius: 20)
                .fill(LinearGradient.cardGradient)

            VStack(alignment: .leading, spacing: 10) {
                Text("Total Saldo")
                    .font(.system(size: 14))
                    .foregroundColor(.white.opacity(0.85))

                Text(isHidden ? "Rp ••••••••" : "Rp 15.750.000")
                    .font(.system(size: 30, weight: .bold))
                    .foregroundColor(.white)

                Button {
                    isHidden.toggle()
                } label: {
                    Text(isHidden ? "Tampilkan" : "Sembunyikan")
                        .font(.system(size: 13, weight: .medium))
                        .foregroundColor(.white)
                        .padding(.horizontal, 16)
                        .padding(.vertical, 6)
                        .background(Color.white.opacity(0.25))
                        .cornerRadius(20)
                }
            }
            .padding(20)
            .frame(maxWidth: .infinity, alignment: .leading)
        }
        .frame(height: 150)
    }
}

// MARK: - Summary Card
struct SummaryCard: View {
    var title: String
    var subtitle: String
    var amount: String
    var badge: String
    var isPositive: Bool

    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            Text(title)
                .font(.system(size: 13, weight: .medium))
                .foregroundColor(.labelGray)
            Text(subtitle)
                .font(.system(size: 12))
                .foregroundColor(.labelGray)

            Text(amount)
                .font(.system(size: 20, weight: .bold))
                .foregroundColor(.textPrimary)
                .padding(.top, 4)

            HStack(spacing: 4) {
                Image(systemName: isPositive ? "arrow.up.right.square.fill" : "arrow.down.right.square.fill")
                    .font(.system(size: 14))
                    .foregroundColor(isPositive ? .incomeGreen : .expenseRed)
                Text(badge)
                    .font(.system(size: 13, weight: .semibold))
                    .foregroundColor(isPositive ? .incomeGreen : .expenseRed)
            }
        }
        .padding(14)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(Color.white)
        .cornerRadius(16)
        .overlay(
            RoundedRectangle(cornerRadius: 16)
                .stroke(Color.cardBorder, lineWidth: 1)
        )
    }
}

// MARK: - Wallets Section
struct WalletsSection: View {
    var wallets: [WalletItem]
    var body: some View {
        VStack(spacing: 0) {
            HStack {
                Text("Wallets")
                    .font(.system(size: 18, weight: .bold))
                    .foregroundColor(.textPrimary)
                Spacer()
                Button(action: {}) {
                    Text("Lihat")
                        .font(.system(size: 15))
                        .foregroundColor(.brandPurple)
                }
            }
            .padding(.bottom, 8)

            VStack(spacing: 0) {
                ForEach(Array(wallets.enumerated()), id: \.element.id) { index, wallet in
                    VStack(spacing: 0) {
                        HStack {
                            VStack(alignment: .leading, spacing: 2) {
                                Text(wallet.name)
                                    .font(.system(size: 15, weight: .semibold))
                                    .foregroundColor(.textPrimary)
                                Text(wallet.type)
                                    .font(.system(size: 13))
                                    .foregroundColor(.labelGray)
                            }
                            Spacer()
                            Text(formatRupiah(wallet.balance, compact: true))
                                .font(.system(size: 15, weight: .semibold))
                                .foregroundColor(.textPrimary)
                        }
                        .padding(.vertical, 14)

                        if index < wallets.count - 1 {
                            Divider()
                        }
                    }
                }
            }
            .padding(.horizontal, 12)
            .background(Color.white)
            .cornerRadius(16)
            .overlay(
                RoundedRectangle(cornerRadius: 16)
                    .stroke(Color.cardBorder, lineWidth: 1)
            )
        }
    }
}

struct NotificationView: View {
    var body: some View {
        List {
            Section("Notifikasi") {
                Text("Belum ada notifikasi")
            }
        }
        .navigationTitle("Notifikasi")
    }
}

#Preview {
    DashboardView(showAddTransaction: .constant(false))
}
