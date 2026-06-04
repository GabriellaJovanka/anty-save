import SwiftUI

struct AddTransactionView: View {
    @Environment(\.dismiss) var dismiss
    @ObservedObject var transactionStore: TransactionStore

    @State private var selectedType = 1  // 0 = Pengeluaran, 1 = Pemasukan
    @State private var amount = "8000000"
    @State private var category = "Gaji"
    @State private var wallet = "BCA Utama"
    @State private var tanggal = Date()
    @State private var catatan = ""

    @State private var showDatePicker = false
    @State private var showKategoriPicker = false
    @State private var showWalletPicker = false

    // Pengeluaran defaults
    private let pengeluaranData = (amount: "25000", category: "Makanan", wallet: "Cash")
    private let pemasukanData   = (amount: "8000000", category: "Gaji", wallet: "BCA Utama")

    private let kategoriOptions = ["Makanan", "Transportasi", "Belanja", "Hiburan", "Kesehatan", "Pendidikan", "Gaji", "Bonus", "Investasi", "Lainnya"]
    private let walletOptions = ["BCA Utama", "BCA Lain", "Cash", "E-Wallet"]

    private var formattedTanggal: String {
        let formatter = DateFormatter()
        formatter.dateFormat = "d MMMM yyyy"
        return formatter.string(from: tanggal)
    }

    private func saveTransaction() {
        let parsedAmount = Double(amount.replacingOccurrences(of: ".", with: "")) ?? 0
        let newTx = AppTransaction(
            type: selectedType == 0 ? .expense : .income,
            amount: parsedAmount,
            category: category,
            wallet: wallet,
            date: tanggal,
            note: catatan
        )
        transactionStore.transactions.insert(newTx, at: 0)
        dismiss()
    }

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
                        TextField("Rp 0", text: $amount)
                            .font(.system(size: 28, weight: .bold))
                            .foregroundColor(.textPrimary)
                            .keyboardType(.numberPad)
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

                            // Kategori
                            EditableRincianRow(
                                icon: "bag.fill",
                                title: "Kategori",
                                value: category,
                                showChevron: true
                            )
                            .onTapGesture { showKategoriPicker = true }

                            Divider().padding(.leading, 48)

                            // Wallet
                            EditableRincianRow(
                                icon: "dollarsign.square.fill",
                                title: "Wallet",
                                value: wallet,
                                showChevron: true
                            )
                            .onTapGesture { showWalletPicker = true }

                            Divider().padding(.leading, 48)

                            // Tanggal
                            EditableRincianRow(
                                icon: "calendar",
                                title: "Tanggal",
                                value: formattedTanggal,
                                showChevron: true
                            )
                            .onTapGesture { showDatePicker = true }

                            Divider().padding(.leading, 48)

                            // Catatan
                            VStack(alignment: .leading, spacing: 4) {
                                HStack(spacing: 14) {
                                    Image(systemName: "doc.fill")
                                        .font(.system(size: 18))
                                        .foregroundColor(.textPrimary)
                                        .frame(width: 24)

                                    Text("Catatan (Opsional)")
                                        .font(.system(size: 15, weight: .semibold))
                                        .foregroundColor(.textPrimary)
                                }

                                TextField("Tulis Catatan...", text: $catatan, axis: .vertical)
                                    .font(.system(size: 13))
                                    .foregroundColor(.labelGray)
                                    .lineLimit(3...6)
                                    .padding(.leading, 38)
                            }
                            .padding(.horizontal, 16)
                            .padding(.vertical, 14)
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
                    saveTransaction()
                }
                .padding(.horizontal, 20)
                .padding(.top, 12)
                .padding(.bottom, 36)
            }
            .background(Color.white)
        }
        .background(Color.white.ignoresSafeArea())
        .sheet(isPresented: $showDatePicker) {
            DatePickerSheet(selectedDate: $tanggal, isPresented: $showDatePicker)
                .presentationDetents([.height(340)])
        }
        .sheet(isPresented: $showKategoriPicker) {
            PickerSheet(title: "Pilih Kategori", options: kategoriOptions, selectedOption: $category, isPresented: $showKategoriPicker)
                .presentationDetents([.height(400)])
        }
        .sheet(isPresented: $showWalletPicker) {
            PickerSheet(title: "Pilih Wallet", options: walletOptions, selectedOption: $wallet, isPresented: $showWalletPicker)
                .presentationDetents([.height(320)])
        }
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

// MARK: - Date Picker Sheet
struct DatePickerSheet: View {
    @Binding var selectedDate: Date
    @Binding var isPresented: Bool

    var body: some View {
        NavigationStack {
            VStack(spacing: 20) {
                DatePicker(
                    "Pilih Tanggal",
                    selection: $selectedDate,
                    displayedComponents: [.date]
                )
                .datePickerStyle(.graphical)
                .labelsHidden()
                .padding(.horizontal, 8)

                Button("Terapkan") {
                    isPresented = false
                }
                .font(.system(size: 15, weight: .semibold))
                .foregroundColor(.white)
                .frame(maxWidth: .infinity)
                .padding(.vertical, 12)
                .background(Color.accentColor)
                .cornerRadius(10)
                .padding(.horizontal, 20)
            }
            .padding(.vertical, 20)
            .navigationTitle("Pilih Tanggal")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Selesai") {
                        isPresented = false
                    }
                    .foregroundColor(.accentColor)
                }
            }
        }
    }
}

// MARK: - Picker Sheet
struct PickerSheet<T: Hashable>: View {
    let title: String
    let options: [T]
    @Binding var selectedOption: T
    @Binding var isPresented: Bool

    var body: some View {
        NavigationStack {
            List(options, id: \.self) { option in
                Button {
                    selectedOption = option
                    isPresented = false
                } label: {
                    HStack {
                        Text(String(describing: option))
                            .foregroundColor(.textPrimary)
                        Spacer()
                        if option == selectedOption {
                            Image(systemName: "checkmark")
                                .foregroundColor(.accentColor)
                        }
                    }
                }
            }
            .listStyle(.plain)
            .navigationTitle(title)
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Selesai") {
                        isPresented = false
                    }
                    .foregroundColor(.accentColor)
                }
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

// MARK: - Editable Rincian Row
struct EditableRincianRow: View {
    var icon: String
    var title: String
    var value: String
    var showChevron: Bool = false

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
                    .foregroundColor(.labelGray)
            }

            Spacer()

            if showChevron {
                Image(systemName: "chevron.right")
                    .font(.system(size: 14))
                    .foregroundColor(Color(.systemGray3))
            }
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 14)
    }
}

#Preview {
    AddTransactionView(transactionStore: TransactionStore())
}
