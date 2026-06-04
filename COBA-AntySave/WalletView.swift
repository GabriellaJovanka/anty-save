import SwiftUI

struct WalletView: View {
    @Environment(\.dismiss) var dismiss
    private let wallets = WalletItem.samples

    var body: some View {
        NavigationStack {
            ScrollView(showsIndicators: false) {
                VStack(spacing: 16) {

                    // MARK: Total Card
                    ZStack {
                        RoundedRectangle(cornerRadius: 20)
                            .fill(LinearGradient.cardGradient)

                        VStack(spacing: 8) {
                            Text("Total Semua Wallet")
                                .font(.system(size: 14))
                                .foregroundColor(.white.opacity(0.85))
                            Text("Rp 15.750.000")
                                .font(.system(size: 28, weight: .bold))
                                .foregroundColor(.white)
                        }
                        .padding(.vertical, 28)
                        .frame(maxWidth: .infinity)
                    }
                    .padding(.horizontal, 16)

                    // MARK: Wallet Cards
                    ForEach(wallets) { wallet in
                        WalletCard(wallet: wallet)
                            .padding(.horizontal, 16)
                    }

                    Spacer(minLength: 40)
                }
                .padding(.top, 16)
            }
            .background(Color.white.ignoresSafeArea())
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button { dismiss() } label: {
                        Image(systemName: "xmark")
                            .font(.system(size: 16, weight: .semibold))
                            .foregroundColor(.textPrimary)
                    }
                }
                ToolbarItem(placement: .principal) {
                    Text("Wallet Saya")
                        .font(.system(size: 17, weight: .semibold))
                }
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button(action: {}) {
                        Image(systemName: "plus")
                            .font(.system(size: 18, weight: .semibold))
                            .foregroundColor(.textPrimary)
                            .frame(width: 36, height: 36)
                            .background(Color.inputBg)
                            .clipShape(Circle())
                    }
                }
            }
        }
    }
}

// MARK: - Wallet Card
struct WalletCard: View {
    var wallet: WalletItem

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            HStack {
                Image(systemName: "banknote")
                    .font(.system(size: 20))
                    .foregroundColor(.textPrimary)
                Spacer()
                Button(action: {}) {
                    Image(systemName: "ellipsis")
                        .font(.system(size: 16))
                        .foregroundColor(.textPrimary)
                }
            }

            VStack(alignment: .leading, spacing: 2) {
                Text(wallet.name)
                    .font(.system(size: 16, weight: .bold))
                    .foregroundColor(.textPrimary)
                Text(wallet.type)
                    .font(.system(size: 13))
                    .foregroundColor(.labelGray)
            }

            Text(formatRupiah(wallet.balance))
                .font(.system(size: 20, weight: .bold))
                .foregroundColor(.textPrimary)
        }
        .padding(18)
        .background(Color.white)
        .cornerRadius(16)
        .shadow(color: Color.black.opacity(0.06), radius: 8, x: 0, y: 2)
    }
}

#Preview {
    WalletView()
}
