import SwiftUI

struct TentangAntySaveView: View {
    @Environment(\.dismiss) var dismiss

    var body: some View {
        NavigationStack {
            ScrollView(showsIndicators: false) {
                VStack(spacing: 24) {

                    // MARK: App Icon + Name
                    VStack(spacing: 12) {
                        AppLogoView(size: 80)

                        VStack(spacing: 4) {
                            Text("AntySave")
                                .font(.system(size: 24, weight: .bold))
                                .foregroundColor(.textPrimary)
                            Text("Versi 1.0.0")
                                .font(.system(size: 14))
                                .foregroundColor(.labelGray)
                            Text("Kelola keuanganmu dengan\nlebih cerdas dan terencana")
                                .font(.system(size: 14))
                                .foregroundColor(.labelGray)
                                .multilineTextAlignment(.center)
                        }
                    }
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 28)
                    .background(Color.white)
                    .cornerRadius(16)
                    .overlay(RoundedRectangle(cornerRadius: 16).stroke(Color.cardBorder, lineWidth: 1))

                    // MARK: Informasi Aplikasi
                    VStack(alignment: .leading, spacing: 8) {
                        SectionLabel(text: "INFORMASI APLIKASI")

                        VStack(spacing: 0) {
                            AboutInfoRow(title: "Versi Aplikasi",   value: "1.0.0")
                            AboutInfoRow(title: "Build Number",     value: "2025.01")
                            AboutInfoRow(title: "Platform",         value: "iOS")
                            AboutInfoRow(title: "Ukuran Aplikasi",  value: "24.5 MB", isLast: true)
                        }
                        .background(Color.white)
                        .cornerRadius(16)
                        .overlay(RoundedRectangle(cornerRadius: 16).stroke(Color.cardBorder, lineWidth: 1))
                    }

                    // MARK: Pengembang
                    VStack(alignment: .leading, spacing: 8) {
                        SectionLabel(text: "PENGEMBANG")

                        VStack(spacing: 0) {
                            AboutInfoRow(title: "Tim Pengembang", value: "AntySave Team")
                            AboutLinkRow(title: "Email Dukungan", value: "support@antysave.id",
                                         url: "mailto:support@antysave.id")
                            AboutLinkRow(title: "Website",        value: "www.antysave.id",
                                         url: "https://www.antysave.id")
                            AboutLinkRow(title: "Instagram",      value: "@antysave.id",
                                         url: "https://instagram.com/antysave.id", isLast: true)
                        }
                        .background(Color.white)
                        .cornerRadius(16)
                        .overlay(RoundedRectangle(cornerRadius: 16).stroke(Color.cardBorder, lineWidth: 1))
                    }

                    // MARK: Hak Cipta
                    VStack(alignment: .leading, spacing: 8) {
                        SectionLabel(text: "HAK CIPTA")

                        Text("© 2026 AntySave. Seluruh hak cipta dilindungi undang-undang. Aplikasi ini dikembangkan untuk membantu masyarakat Indonesia mengelola keuangan pribadi dengan lebih baik.")
                            .font(.system(size: 13))
                            .foregroundColor(.labelGray)
                            .padding(16)
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .background(Color.white)
                            .cornerRadius(16)
                            .overlay(RoundedRectangle(cornerRadius: 16).stroke(Color.cardBorder, lineWidth: 1))
                    }

                    Spacer(minLength: 40)
                }
                .padding(.horizontal, 16)
                .padding(.top, 24)
            }
            .background(Color(hex: "#F5F5F8").ignoresSafeArea())
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button { dismiss() } label: {
                        Image(systemName: "chevron.left")
                            .font(.system(size: 16, weight: .semibold))
                            .foregroundColor(.textPrimary)
                    }
                }
                ToolbarItem(placement: .principal) {
                    Text("Tentang AntySave")
                        .font(.system(size: 17, weight: .semibold))
                }
            }
        }
    }
}

// MARK: - Supporting Rows
struct AboutInfoRow: View {
    var title: String
    var value: String
    var isLast: Bool = false

    var body: some View {
        VStack(spacing: 0) {
            HStack {
                Text(title)
                    .font(.system(size: 15, weight: .medium))
                    .foregroundColor(.textPrimary)
                Spacer()
                Text(value)
                    .font(.system(size: 14))
                    .foregroundColor(.labelGray)
            }
            .padding(.horizontal, 16)
            .padding(.vertical, 14)
            if !isLast { Divider().padding(.leading, 16) }
        }
    }
}

struct AboutLinkRow: View {
    var title: String
    var value: String
    var url: String
    var isLast: Bool = false

    var body: some View {
        VStack(spacing: 0) {
            HStack {
                Text(title)
                    .font(.system(size: 15, weight: .medium))
                    .foregroundColor(.textPrimary)
                Spacer()
                if let linkUrl = URL(string: url) {
                    Link(value, destination: linkUrl)
                        .font(.system(size: 14))
                        .foregroundColor(.brandPurple)
                }
            }
            .padding(.horizontal, 16)
            .padding(.vertical, 14)
            if !isLast { Divider().padding(.leading, 16) }
        }
    }
}

#Preview {
    TentangAntySaveView()
}
