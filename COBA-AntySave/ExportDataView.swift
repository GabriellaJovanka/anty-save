import SwiftUI

struct ExportDataView: View {
    @Environment(\.dismiss) var dismiss
    @State private var periode     = "01 Jan - 31 Jan"
    @State private var filterWallet = "Semua Wallet"
    @State private var ringkasan      = true
    @State private var detailTransaksi = true
    @State private var grafikKategori  = true

    var body: some View {
        NavigationStack {
            ScrollView(showsIndicators: false) {
                VStack(spacing: 0) {

                    // MARK: Periode Laporan
                    VStack(alignment: .leading, spacing: 8) {
                        SectionLabel(text: "PERIODE LAPORAN")
                        SelectorRow(value: $periode)
                    }
                    .padding(.horizontal, 20)
                    .padding(.top, 20)

                    // MARK: Filter Laporan
                    VStack(alignment: .leading, spacing: 8) {
                        SectionLabel(text: "FILTER LAPORAN")
                        SelectorRow(value: $filterWallet)
                    }
                    .padding(.horizontal, 20)
                    .padding(.top, 20)

                    // MARK: Preview Laporan
                    VStack(alignment: .leading, spacing: 14) {
                        Text("Preview Laporan")
                            .font(.system(size: 15, weight: .bold))
                            .foregroundColor(.textPrimary)

                        VStack(spacing: 8) {
                            PreviewRow(label: "Total Pemasukan :", value: "Rp 8.500.000",   valueColor: .incomeGreen)
                            PreviewRow(label: "Total Pengeluaran :", value: "Rp 4.250.000", valueColor: .expenseRed)
                        }

                        Divider()

                        VStack(spacing: 8) {
                            PreviewRow(label: "Saldo Akhir :", value: "+ Rp 4.250.000",    valueColor: .incomeGreen)
                            PreviewRow(label: "Jumlah Transaksi :", value: "47",            valueColor: .textPrimary)
                        }
                    }
                    .padding(16)
                    .background(Color.inputBg)
                    .cornerRadius(16)
                    .padding(.horizontal, 20)
                    .padding(.top, 24)

                    // MARK: Format Laporan
                    VStack(alignment: .leading, spacing: 8) {
                        SectionLabel(text: "FORMAT LAPORAN")
                        VStack(spacing: 0) {
                            FormatToggleRow(label: "Ringkasan",          value: $ringkasan)
                            Divider().padding(.leading, 16)
                            FormatToggleRow(label: "Detail Transaksi",   value: $detailTransaksi)
                            Divider().padding(.leading, 16)
                            FormatToggleRow(label: "Grafik Kategori",    value: $grafikKategori, isLast: true)
                        }
                        .background(Color.white)
                        .cornerRadius(16)
                        .overlay(RoundedRectangle(cornerRadius: 16).stroke(Color.cardBorder, lineWidth: 1))
                    }
                    .padding(.horizontal, 20)
                    .padding(.top, 20)

                    // MARK: Generate PDF Button
                    GradientButton(title: "GENERATE PDF") {}
                        .padding(.horizontal, 20)
                        .padding(.top, 28)
                        .padding(.bottom, 40)
                }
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
                    Text("Export Data")
                        .font(.system(size: 17, weight: .semibold))
                }
            }
        }
    }
}

// MARK: - Selector Row
struct SelectorRow: View {
    @Binding var value: String
    var body: some View {
        HStack {
            Text(value)
                .font(.system(size: 15, weight: .semibold))
                .foregroundColor(.textPrimary)
            Spacer()
            Image(systemName: "chevron.right")
                .font(.system(size: 14))
                .foregroundColor(.labelGray)
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 16)
        .background(Color.white)
        .cornerRadius(14)
        .overlay(RoundedRectangle(cornerRadius: 14).stroke(Color.cardBorder, lineWidth: 1))
    }
}

// MARK: - Preview Row
struct PreviewRow: View {
    var label: String
    var value: String
    var valueColor: Color
    var body: some View {
        HStack {
            Text(label)
                .font(.system(size: 14))
                .foregroundColor(.labelGray)
            Spacer()
            Text(value)
                .font(.system(size: 14, weight: .semibold))
                .foregroundColor(valueColor)
        }
    }
}

// MARK: - Format Toggle Row
struct FormatToggleRow: View {
    var label: String
    @Binding var value: Bool
    var isLast: Bool = false

    var body: some View {
        HStack {
            Text(label)
                .font(.system(size: 15))
                .foregroundColor(.textPrimary)
            Spacer()
            Toggle("", isOn: $value)
                .labelsHidden()
                .tint(.incomeGreen)
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 14)
    }
}

#Preview {
    ExportDataView()
}
