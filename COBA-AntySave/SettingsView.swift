import SwiftUI

struct SettingsView: View {
    @Binding var isLoggedIn: Bool
    @Environment(\.dismiss) var dismiss
    @State private var notifikasi = true
    @State private var showEditProfile      = false
    @State private var showKeamanan         = false
    @State private var showWallet           = false
    @State private var showExport           = false
    @State private var showTentang          = false
    @State private var showSyarat           = false
    @State private var showKebijakan        = false
    @State private var showRating           = false
    @State private var showHapusAkunAlert   = false

    var body: some View {
        NavigationStack {
            ScrollView(showsIndicators: false) {
                VStack(spacing: 0) {

                    // MARK: Profile Header (gradient banner)
                    ZStack {
                        LinearGradient.cardGradient
                            .frame(maxWidth: .infinity)
                            .frame(height: 180)

                        VStack(spacing: 8) {
                            Circle()
                                .fill(Color(.systemGray4))
                                .frame(width: 80, height: 80)
                                .overlay(
                                    Image(systemName: "person.fill")
                                        .font(.system(size: 36))
                                        .foregroundColor(Color(.systemGray2))
                                )

                            Text("Erlina Putri Lestari")
                                .font(.system(size: 18, weight: .bold))
                                .foregroundColor(.white)
                            Text("erlinaputri@gmail.com")
                                .font(.system(size: 14))
                                .foregroundColor(.white.opacity(0.85))
                        }
                    }

                    VStack(spacing: 24) {

                        // MARK: AKUN
                        SettingsSection(title: "AKUN") {
                            SettingsRow(title: "Edit Profile",          subtitle: "Nama, email, foto profile")         { showEditProfile = true }
                            SettingsRow(title: "Keamanan",              subtitle: "Password, PIN, biometrik")           { showKeamanan = true }
                            SettingsRow(title: "Backup & Sinkronisasi", subtitle: "Terakhir: 2 jam lalu", isLast: true) {}
                        }

                        // MARK: PREFERENSI
                        SettingsSection(title: "PREFERENSI") {
                            SettingsRowValue(title: "Tema",   value: "Terang")
                            SettingsRowValue(title: "Bahasa", value: "Indonesia")
                            HStack {
                                Text("Notifikasi")
                                    .font(.system(size: 15, weight: .medium))
                                    .foregroundColor(.textPrimary)
                                Spacer()
                                Toggle("", isOn: $notifikasi)
                                    .labelsHidden()
                                    .tint(.incomeGreen)
                            }
                            .padding(.horizontal, 16)
                            .padding(.vertical, 14)
                        }

                        // MARK: DATA
                        SettingsSection(title: "DATA") {
                            SettingsRow(title: "Export Data", subtitle: "Download semua data Anda") { showExport = true }
                            SettingsRow(title: "Wallet",      subtitle: "Pilihan Wallet")           { showWallet = true }
                            SettingsRow(title: "Hapus Akun",  subtitle: "Permanen, tidak bisa di batalkan",
                                        titleColor: .expenseRed, isLast: true)                      { showHapusAkunAlert = true }
                        }

                        // MARK: TENTANG
                        SettingsSection(title: "TENTANG") {
                            SettingsRow(title: "Tentang antysave",  subtitle: "")             { showTentang = true }
                            SettingsRow(title: "Syarat & Ketentuan", subtitle: "")            { showSyarat = true }
                            SettingsRow(title: "Kebijakan Privasi",  subtitle: "")            { showKebijakan = true }
                            SettingsRow(title: "Beri Rating",        subtitle: "Bantu kami berkembang",
                                        isLast: true)                                          { showRating = true }
                        }

                        // MARK: Keluar
                        Button {
                            isLoggedIn = false
                            dismiss()
                        } label: {
                            Text("KELUAR")
                                .font(.system(size: 15, weight: .bold))
                                .foregroundColor(.expenseRed)
                                .frame(maxWidth: .infinity)
                                .padding(.vertical, 16)
                                .background(Color.white)
                                .cornerRadius(16)
                                .overlay(RoundedRectangle(cornerRadius: 16).stroke(Color.cardBorder, lineWidth: 1))
                        }
                    }
                    .padding(.top, 24)
                    .padding(.horizontal, 16)
                    .padding(.bottom, 48)
                }
            }
            .background(Color(hex: "#F5F5F8").ignoresSafeArea())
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
                    Text("Settings")
                        .font(.system(size: 17, weight: .semibold))
                }
            }
        }
        .sheet(isPresented: $showEditProfile)  { EditProfileView() }
        .sheet(isPresented: $showKeamanan)     { KeamananView() }
        .sheet(isPresented: $showWallet)       { WalletView() }
        .sheet(isPresented: $showExport)       { ExportDataView() }
        .sheet(isPresented: $showTentang)      { TentangAntySaveView() }
        .sheet(isPresented: $showSyarat)       { SyaratKetentuanView() }
        .sheet(isPresented: $showKebijakan)    { KebijakanPrivasiView() }
        .sheet(isPresented: $showRating)       { BeriRatingView() }
        .alert("Hapus Akun", isPresented: $showHapusAkunAlert) {
            Button("Hapus", role: .destructive) {
                isLoggedIn = false
                dismiss()
            }
            Button("Batal", role: .cancel) {}
        } message: {
            Text("Apakah kamu yakin ingin menghapus akun? Tindakan ini bersifat permanen dan tidak dapat dibatalkan.")
        }
    }
}

// MARK: - Settings Section
struct SettingsSection<Content: View>: View {
    var title: String
    @ViewBuilder var content: Content

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            SectionLabel(text: title)

            VStack(spacing: 0) {
                content
            }
            .background(Color.white)
            .cornerRadius(16)
            .overlay(RoundedRectangle(cornerRadius: 16).stroke(Color.cardBorder, lineWidth: 1))
        }
    }
}

struct SettingsRow: View {
    var title: String
    var subtitle: String
    var titleColor: Color = .textPrimary
    var isLast: Bool = false
    var action: () -> Void

    var body: some View {
        VStack(spacing: 0) {
            Button(action: action) {
                HStack {
                    VStack(alignment: .leading, spacing: 2) {
                        Text(title)
                            .font(.system(size: 15, weight: .semibold))
                            .foregroundColor(titleColor)
                        if !subtitle.isEmpty {
                            Text(subtitle)
                                .font(.system(size: 13))
                                .foregroundColor(.labelGray)
                        }
                    }
                    Spacer()
                    Image(systemName: "chevron.right")
                        .font(.system(size: 14))
                        .foregroundColor(Color(.systemGray3))
                }
                .padding(.horizontal, 16)
                .padding(.vertical, 14)
            }
            if !isLast { Divider().padding(.leading, 16) }
        }
    }
}

struct SettingsRowValue: View {
    var title: String
    var value: String

    var body: some View {
        VStack(spacing: 0) {
            HStack {
                Text(title)
                    .font(.system(size: 15, weight: .medium))
                    .foregroundColor(.textPrimary)
                Spacer()
                HStack(spacing: 4) {
                    Text(value)
                        .font(.system(size: 14))
                        .foregroundColor(.labelGray)
                    Image(systemName: "chevron.right")
                        .font(.system(size: 13))
                        .foregroundColor(Color(.systemGray3))
                }
            }
            .padding(.horizontal, 16)
            .padding(.vertical, 14)
            Divider().padding(.leading, 16)
        }
    }
}

#Preview {
    SettingsView(isLoggedIn: .constant(true))
}
