import SwiftUI

// MARK: - Models

struct NotifItem: Identifiable {
    let id = UUID()
    let icon: String
    let iconColor: Color
    let bgColor: Color
    let title: String
    let description: String
    let boldWords: [String]
    let time: String
    var isUnread: Bool = false
}

struct NotifSection: Identifiable {
    let id = UUID()
    let header: String
    var items: [NotifItem]
}

// MARK: - NotifikasiView

struct NotifikasiView: View {
    @Environment(\.dismiss) private var dismiss
    @State private var sections: [NotifSection] = NotifikasiView.sampleData
    @State private var showMonthPicker = false
    @State private var selectedMonth: Date = Date()

    private var unreadCount: Int {
        sections.flatMap(\.items).filter(\.isUnread).count
    }

    private var selectedMonthText: String {
        let formatter = DateFormatter()
        formatter.dateFormat = "MMMM yyyy"
        return formatter.string(from: selectedMonth)
    }

    var body: some View {
        VStack(spacing: 0) {
            navBar
            filterBar
            notifList
        }
        .background(Color(.systemGroupedBackground))
        .ignoresSafeArea(edges: .bottom)
        .overlay { monthPickerOverlay }
    }

    private var monthPickerOverlay: some View {
        ZStack {
            if showMonthPicker {
                Color.black.opacity(0.4)
                    .ignoresSafeArea()
                    .onTapGesture {
                        showMonthPicker = false
                    }

                VStack(spacing: 16) {
                    Text("Pilih Bulan")
                        .font(.system(size: 17, weight: .semibold))

                    DatePicker(
                        "Pilih Bulan",
                        selection: $selectedMonth,
                        displayedComponents: [.date]
                    )
                    .datePickerStyle(.graphical)
                    .labelsHidden()

                    Button("Terapkan") {
                        showMonthPicker = false
                    }
                    .font(.system(size: 15, weight: .semibold))
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 12)
                    .background(Color.accentColor)
                    .clipShape(RoundedRectangle(cornerRadius: 10))
                }
                .padding(20)
                .background(Color(.systemBackground))
                .clipShape(RoundedRectangle(cornerRadius: 20))
                .shadow(color: .black.opacity(0.2), radius: 20, x: 0, y: 10)
                .padding(.horizontal, 40)
            }
        }
        .animation(.easeInOut(duration: 0.25), value: showMonthPicker)
    }

    // MARK: - Navigation Bar

    private var navBar: some View {
        HStack {
            Button {
                dismiss()
            } label: {
                Image(systemName: "xmark")
                    .font(.system(size: 14, weight: .medium))
                    .foregroundColor(.primary)
                    .frame(width: 30, height: 30)
                    .background(Color(.systemGray5))
                    .clipShape(Circle())
            }

            Spacer()

            Text("Notifikasi")
                .font(.system(size: 17, weight: .semibold))

            Spacer()

            Button("Tandai Semua", action: markAllAsRead)
                .font(.system(size: 15))
                .foregroundColor(.accentColor)
        }
        .padding(.horizontal, 20)
        .padding(.vertical, 14)
        .background(Color(.systemBackground))
        .overlay(alignment: .bottom) { Divider() }
    }

    // MARK: - Filter Bar

    private var filterBar: some View {
        HStack(spacing: 10) {
            // Month picker button
            HStack(spacing: 5) {
                Image(systemName: "calendar")
                    .font(.system(size: 12))
                Text(selectedMonthText)
                    .font(.system(size: 13, weight: .medium))
                Image(systemName: "chevron.down")
                    .font(.system(size: 10))
            }
            .foregroundColor(.primary)
            .padding(.horizontal, 12)
            .padding(.vertical, 8)
            .background(Color(.systemBackground))
            .clipShape(Capsule())
            .overlay(Capsule().stroke(Color(.systemGray4), lineWidth: 1))
            .onTapGesture {
                showMonthPicker = true
            }

            chip {
                HStack(spacing: 6) {
                    Text("Belum Dibaca")
                        .font(.system(size: 13, weight: .medium))
                    Text("\(unreadCount)")
                        .font(.system(size: 11, weight: .bold))
                        .foregroundColor(.white)
                        .frame(width: 20, height: 20)
                        .background(Color.accentColor)
                        .clipShape(Circle())
                }
            }

            Spacer()
        }
        .foregroundColor(.primary)
        .padding(.horizontal, 16)
        .padding(.vertical, 12)
    }

    @ViewBuilder
    private func chip<C: View>(@ViewBuilder content: () -> C) -> some View {
        Button(action: {}) {
            content()
                .foregroundColor(.primary)
                .padding(.horizontal, 12)
                .padding(.vertical, 8)
                .background(Color(.systemBackground))
                .clipShape(Capsule())
                .overlay(Capsule().stroke(Color(.systemGray4), lineWidth: 1))
        }
        .buttonStyle(.plain)
    }

    // MARK: - Notification List

    private var notifList: some View {
        ScrollView {
            LazyVStack(alignment: .leading, spacing: 0) {
                ForEach(sections) { section in
                    sectionCard(section)
                }
                Spacer(minLength: 32)
            }
        }
    }

    // MARK: - Section Card

    private func sectionCard(_ section: NotifSection) -> some View {
        VStack(alignment: .leading, spacing: 0) {
            Text(section.header)
                .font(.system(size: 12, weight: .semibold))
                .foregroundColor(.secondary)
                .tracking(0.4)
                .padding(.horizontal, 20)
                .padding(.top, 24)
                .padding(.bottom, 10)

            VStack(spacing: 0) {
                ForEach(Array(section.items.enumerated()), id: \.element.id) { idx, item in
                    notifRow(item)

                    if idx < section.items.count - 1 {
                        Divider()
                            .padding(.leading, 74)
                    }
                }
            }
            .background(Color(.systemBackground))
            .clipShape(RoundedRectangle(cornerRadius: 14))
            .shadow(color: .black.opacity(0.04), radius: 4, x: 0, y: 2)
            .padding(.horizontal, 16)
        }
    }

    // MARK: - Notification Row

    private func notifRow(_ item: NotifItem) -> some View {
        HStack(alignment: .top, spacing: 14) {
            // Colored icon bubble
            ZStack {
                Circle()
                    .fill(item.bgColor)
                    .frame(width: 44, height: 44)
                Image(systemName: item.icon)
                    .font(.system(size: 20))
                    .foregroundColor(item.iconColor)
            }

            // Text content
            VStack(alignment: .leading, spacing: 3) {
                HStack(alignment: .center) {
                    Text(item.title)
                        .font(.system(size: 14, weight: .semibold))
                        .foregroundColor(.primary)
                    Spacer()
                    if item.isUnread {
                        Circle()
                            .fill(Color.accentColor)
                            .frame(width: 8, height: 8)
                    }
                }

                styledText(item.description, boldWords: item.boldWords)
                    .multilineTextAlignment(.leading)
                    .fixedSize(horizontal: false, vertical: true)

                Text(item.time)
                    .font(.system(size: 11))
                    .foregroundColor(Color(.systemGray3))
                    .padding(.top, 2)
            }
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 14)
        .contentShape(Rectangle())
    }

    // MARK: - Styled Description Text
    //
    // Builds a `Text` with mixed regular (.secondary) and bold (.primary)
    // runs by concatenating Text fragments — no AttributedString needed.

    private func styledText(_ text: String, boldWords: [String]) -> Text {
        guard !boldWords.isEmpty else {
            return Text(text)
                .font(.system(size: 13))
                .foregroundColor(.secondary)
        }

        // Split the full string into ordered (text, isBold) segments
        var segments: [(String, Bool)] = []
        var remaining = text

        while !remaining.isEmpty {
            // Find the earliest-occurring bold word
            var firstRange: Range<String.Index>? = nil
            var firstWord = ""
            for word in boldWords {
                if let r = remaining.range(of: word, options: .literal) {
                    if firstRange == nil || r.lowerBound < firstRange!.lowerBound {
                        firstRange = r
                        firstWord = word
                    }
                }
            }

            if let r = firstRange {
                let before = String(remaining[..<r.lowerBound])
                if !before.isEmpty { segments.append((before, false)) }
                segments.append((firstWord, true))
                remaining = String(remaining[r.upperBound...])
            } else {
                segments.append((remaining, false))
                remaining = ""
            }
        }

        // Reduce segments into a single concatenated Text
        return segments.reduce(Text("")) { result, seg in
            let fragment = Text(seg.0)
                .font(.system(size: 13, weight: seg.1 ? .semibold : .regular))
            let colored: Text = seg.1
                ? fragment.foregroundColor(.primary)
                : fragment.foregroundColor(.secondary)
            return result + colored
        }
    }

    // MARK: - Actions

    private func markAllAsRead() {
        withAnimation(.easeInOut(duration: 0.25)) {
            for i in sections.indices {
                for j in sections[i].items.indices {
                    sections[i].items[j].isUnread = false
                }
            }
        }
    }
}

// MARK: - Sample Data

extension NotifikasiView {
    static let sampleData: [NotifSection] = [
        .init(header: "HARI INI", items: [
            .init(
                icon: "exclamationmark.triangle.fill",
                iconColor: .orange,
                bgColor: Color.orange.opacity(0.12),
                title: "Anggaran Hampir Habis!",
                description: "Pengeluaran Makanan bulan ini sudah mencapai 85% dari anggaran yang ditetapkan.",
                boldWords: ["Makanan"],
                time: "14:30",
                isUnread: true
            ),
            .init(
                icon: "checkmark.circle.fill",
                iconColor: Color(red: 0.20, green: 0.72, blue: 0.35),
                bgColor: Color(red: 0.20, green: 0.72, blue: 0.35).opacity(0.12),
                title: "Transaksi Berhasil Dicatat",
                description: "Pengeluaran Rp 25.000 untuk Makanan di BCA Utama berhasil disimpan.",
                boldWords: ["Rp 25.000"],
                time: "09:15",
                isUnread: true
            ),
            .init(
                icon: "calendar",
                iconColor: .purple,
                bgColor: Color.purple.opacity(0.12),
                title: "Pengingat Catat Pengeluaran",
                description: "Jangan lupa mencatat pengeluaran hari ini agar laporan keuanganmu tetap akurat.",
                boldWords: [],
                time: "08:00",
                isUnread: true
            )
        ]),

        .init(header: "KEMARIN", items: [
            .init(
                icon: "scope",
                iconColor: Color(red: 0.94, green: 0.72, blue: 0.10),
                bgColor: Color(red: 0.94, green: 0.72, blue: 0.10).opacity(0.12),
                title: "Target Tabungan Hampir Tercapai",
                description: "Target Dana Darurat sudah mencapai 80% dari total yang ditentukan. Terus semangat!",
                boldWords: ["Dana Darurat"],
                time: "18:45"
            ),
            .init(
                icon: "icloud.and.arrow.up.fill",
                iconColor: Color(red: 0.20, green: 0.50, blue: 0.95),
                bgColor: Color(red: 0.20, green: 0.50, blue: 0.95).opacity(0.12),
                title: "Backup Data Berhasil",
                description: "Semua data keuanganmu telah berhasil dicadangkan ke cloud. Data aman terlindungi.",
                boldWords: [],
                time: "12:00"
            )
        ]),

        .init(header: "MINGGU LALU", items: [
            .init(
                icon: "chart.bar.fill",
                iconColor: Color(red: 0.88, green: 0.22, blue: 0.65),
                bgColor: Color(red: 0.88, green: 0.22, blue: 0.65).opacity(0.12),
                title: "Laporan Bulanan Siap!",
                description: "Laporan keuangan Januari 2026 sudah tersedia. Lihat ringkasan pemasukan dan pengeluaranmu.",
                boldWords: ["Januari 2026"],
                time: "31 Jan · 09:00"
            ),
            .init(
                icon: "creditcard.fill",
                iconColor: Color(red: 0.90, green: 0.22, blue: 0.22),
                bgColor: Color(red: 0.90, green: 0.22, blue: 0.22).opacity(0.12),
                title: "Tagihan Akan Jatuh Tempo",
                description: "Tagihan Listrik PLN sebesar Rp 350.000 akan jatuh tempo dalam 2 hari. Segera bayar!",
                boldWords: ["Listrik PLN", "Rp 350.000"],
                time: "30 Jan · 15:00"
            ),
            .init(
                icon: "arrow.up.circle.fill",
                iconColor: Color(red: 0.20, green: 0.72, blue: 0.35),
                bgColor: Color(red: 0.20, green: 0.72, blue: 0.35).opacity(0.12),
                title: "Pemasukan Diterima",
                description: "Pemasukan Rp 8.500.000 dari Gaji Bulanan telah masuk ke BCA Utama.",
                boldWords: ["Rp 8.500.000"],
                time: "28 Jan · 10:30"
            )
        ]),

        .init(header: "BULAN LALU", items: [
            .init(
                icon: "checkmark.circle.fill",
                iconColor: Color(red: 0.20, green: 0.72, blue: 0.35),
                bgColor: Color(red: 0.20, green: 0.72, blue: 0.35).opacity(0.12),
                title: "Transaksi Berhasil Dicatat",
                description: "Pengeluaran Rp 150.000 untuk Transportasi berhasil disimpan.",
                boldWords: ["Rp 150.000", "Transportasi"],
                time: "25 Des · 14:20"
            ),
            .init(
                icon: "exclamationmark.triangle.fill",
                iconColor: .orange,
                bgColor: Color.orange.opacity(0.12),
                title: "Anggaran Hiburan Habis",
                description: "Anggaran Hiburan bulan ini sudah terpakai 100%. Hemat ya!",
                boldWords: ["Hiburan"],
                time: "20 Des · 11:00"
            )
        ])
    ]
}

// MARK: - Preview

struct NotifikasiView_Previews: PreviewProvider {
    static var previews: some View {
        NotifikasiView()
    }
}
