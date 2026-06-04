import SwiftUI

struct AddTransactionView: View {
    @Environment(\.dismiss) var dismiss
    @State private var selectedType = 1  // 0 = Pengeluaran, 1 = Pemasukan
    @State private var amount = "Rp 8.000.000"
    @State private var category = "Gaji"
    @State private var wallet = "BCA Utama"
    @State private var tanggal = "11 Februari 2026"
    @State private var catatan = ""

    // Pengeluaran defaults
    private let pengeluaranData = (amount: "Rp 25.000", category: "Makanan", wallet: "Cash")
    private let pemasukanData   = (amount: "Rp 8.000.000", category: "Gaji", wallet: "BCA Utama")

    var body: some View {
        VStack(spacing: 0) {

            // MARK: Top Bar
            HStack {
                Button { dismiss() } label: {
                    Image(systemName: "xmark")
                        .font(.system(size: 18, weight: .semibold))
                        .foregroundColor(.brandPurple)
                }
                Spacer()
                Text("Transaksi Baru")
                    .font(.system(size: 17, weight: .semibold))
                    .foregroundColor(.textPrimary)
                Spacer()
                // Spacer for symmetry
                Color.clear.frame(width: 24, height: 24)
            }
            .padding(.horizontal, 20)
            .padding(.vertical, 16)

            Divider()

            ScrollView(showsIndicators: false) {
                VStack(spacing: 0) {

                    // MARK: Segmented Control
                    HStack(spacing: 0) {
                        TypeButton(title: "Pengeluaran", index: 0, selected: $selectedType)
                        TypeButton(title: "Pemasukan",   index: 1, selected: $selectedType)
                    }
                    .background(Color.inputBg)
                    .cornerRadius(12)
                    .padding(.horizontal, 20)
                    .padding(.top, 16)
                    .onChange(of: selectedType) { newVal in
                        if newVal == 0 {
                            amount   = pengeluaranData.amount
                            category = pengeluaranData.category
                            wallet   = pengeluaranData.wallet
                        } else {
                            amount   = pemasukanData.amount
                            category = pemasukanData.category
                            wallet   = pemasukanData.wallet
                        }
                    }

                    // MARK: Nominal
                    VStack(alignment: .leading, spacing: 10) {
                        SectionLabel(text: "NOMINAL")
                        Text(amount)
                            .font(.system(size: 28, weight: .bold))
                            .foregroundColor(.textPrimary)
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .padding(.horizontal, 16)
                            .padding(.vertical, 18)
                            .background(Color.white)
                            .cornerRadius(14)
                            .overlay(
                                RoundedRectangle(cornerRadius: 14)
                                    .stroke(Color.cardBorder, lineWidth: 1)
                            )
                    }
                    .padding(.horizontal, 20)
                    .padding(.top, 20)

                    // MARK: Rincian
                    VStack(alignment: .leading, spacing: 12) {
                        SectionLabel(text: "RINCIAN")

                        VStack(spacing: 0) {
                            RincianRow(
                                icon: "bag.fill",
                                title: "Kategori",
                                value: category
                            )
                            Divider().padding(.leading, 48)
                            RincianRow(
                                icon: "dollarsign.square.fill",
                                title: "Wallet",
                                value: wallet
                            )
                            Divider().padding(.leading, 48)
                            RincianRow(
                                icon: "calendar",
                                title: "Tanggal",
                                value: tanggal
                            )
                            Divider().padding(.leading, 48)
                            RincianRow(
                                icon: "doc.fill",
                                title: "Catatan(Opsional)",
                                value: catatan.isEmpty ? "Tulis Catatan..." : catatan,
                                isPlaceholder: catatan.isEmpty
                            )
                        }
                        .background(Color.white)
                        .cornerRadius(16)
                        .overlay(
                            RoundedRectangle(cornerRadius: 16)
                                .stroke(Color.cardBorder, lineWidth: 1)
                        )
                    }
                    .padding(.horizontal, 20)
                    .padding(.top, 20)

                    Spacer(minLength: 120)
                }
            }

            // MARK: Simpan Button
            VStack {
                GradientButton(title: "Simpan Transaksi") {
                    dismiss()
                }
                .padding(.horizontal, 20)
                .padding(.top, 12)
                .padding(.bottom, 36)
            }
            .background(Color.white)
        }
        .background(Color.white.ignoresSafeArea())
        .onAppear {
            if selectedType == 1 {
                amount   = pemasukanData.amount
                category = pemasukanData.category
                wallet   = pemasukanData.wallet
            } else {
                amount   = pengeluaranData.amount
                category = pengeluaranData.category
                wallet   = pengeluaranData.wallet
            }
        }
    }
}

// MARK: - Type Button (Pengeluaran/Pemasukan)
struct TypeButton: View {
    var title: String
    var index: Int
    @Binding var selected: Int

    var isSelected: Bool { selected == index }

    var body: some View {
        Button { selected = index } label: {
            Text(title)
                .font(.system(size: 15, weight: isSelected ? .semibold : .regular))
                .foregroundColor(isSelected ? .textPrimary : .labelGray)
                .frame(maxWidth: .infinity)
                .padding(.vertical, 10)
                .background(
                    isSelected
                    ? AnyView(Color.white.cornerRadius(10))
                    : AnyView(Color.clear)
                )
                .padding(3)
        }
    }
}

// MARK: - Rincian Row
struct RincianRow: View {
    var icon: String
    var title: String
    var value: String
    var isPlaceholder: Bool = false

    var body: some View {
        HStack(spacing: 14) {
            Image(systemName: icon)
                .font(.system(size: 18))
                .foregroundColor(.textPrimary)
                .frame(width: 24)

            VStack(alignment: .leading, spacing: 1) {
                Text(title)
                    .font(.system(size: 15, weight: .semibold))
                    .foregroundColor(.textPrimary)
                Text(value)
                    .font(.system(size: 13))
                    .foregroundColor(isPlaceholder ? .labelGray : .labelGray)
            }

            Spacer()

            Image(systemName: "chevron.right")
                .font(.system(size: 14))
                .foregroundColor(Color(.systemGray3))
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 14)
    }
}

#Preview {
    AddTransactionView()
}
