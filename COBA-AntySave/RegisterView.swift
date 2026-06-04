import SwiftUI

struct RegisterView: View {
    @Binding var showRegister: Bool
    @Binding var isLoggedIn: Bool

    @State private var fullName   = ""
    @State private var email       = ""
    @State private var password   = ""
    @State private var isAgreed   = true
    @State private var isLoading  = false
    @State private var errorMessage = ""

    private let features = [
        "Gratis selamanya, tanpa biaya tersembunyi",
        "Data tersimpan aman dengan enkripsi",
        "Backup otomatis ke cloud",
        "Export laporan PDF kapan saja"
    ]

    var body: some View {
        ScrollView(showsIndicators: false) {
            VStack(spacing: 0) {
                VStack(spacing: 10) {
                    AppLogoView(size: 100)
                        .padding(.top, 56)
                    Text("Selamat Datang")
                        .font(.system(size: 28, weight: .bold))
                        .foregroundColor(.textPrimary)
                    Text("Daftar gratis dalam 30 detik")
                        .font(.system(size: 15))
                        .foregroundColor(.labelGray)
                }
                .padding(.bottom, 28)

                VStack(alignment: .leading, spacing: 14) {
                    ForEach(features, id: \.self) { f in
                        Text(f).font(.system(size: 15)).foregroundColor(.textPrimary)
                            .frame(maxWidth: .infinity, alignment: .leading)
                    }
                }
                .padding(.horizontal, 20).padding(.vertical, 20)
                .background(Color.inputBg).cornerRadius(18)
                .padding(.horizontal, 24).padding(.bottom, 22)

                VStack(spacing: 14) {
                    PlainTextField(placeholder: "Nama Lengkap", text: $fullName)
                    PlainTextField(placeholder: "Email", text: $email, keyboardType: .emailAddress)
                    PlainTextField(placeholder: "Password (min. 6 karakter)", text: $password, isSecure: true)

                    if !errorMessage.isEmpty {
                        Text(errorMessage)
                            .font(.system(size: 13))
                            .foregroundColor(.red)
                            .frame(maxWidth: .infinity, alignment: .leading)
                    }

                    HStack(alignment: .top, spacing: 12) {
                        Button { isAgreed.toggle() } label: {
                            ZStack {
                                Circle()
                                    .fill(isAgreed
                                          ? AnyShapeStyle(LinearGradient.brandHorizontal)
                                          : AnyShapeStyle(Color.inputBg))
                                    .frame(width: 28, height: 28)
                                if isAgreed {
                                    Image(systemName: "checkmark")
                                        .font(.system(size: 13, weight: .bold))
                                        .foregroundColor(.white)
                                }
                            }
                        }
                        HStack(spacing: 0) {
                            Text("Saya setuju dengan ").font(.system(size: 14)).foregroundColor(Color(.systemGray))
                            Button(action: {}) {
                                Text("Syarat & Ketentuan").font(.system(size: 14)).foregroundColor(.brandPurple)
                            }
                        }
                        .padding(.top, 4)
                        Spacer()
                    }
                    .padding(.vertical, 4)

                    GradientButton(title: isLoading ? "Mendaftar..." : "Daftar Gratis") {
                        guard !fullName.isEmpty else {
                            errorMessage = "Nama lengkap tidak boleh kosong"
                            return
                        }
                        guard !email.isEmpty else {
                            errorMessage = "Email tidak boleh kosong"
                            return
                        }
                        guard password.count >= 6 else {
                            errorMessage = "Password minimal 6 karakter"
                            return
                        }

                        isLoading    = true
                        errorMessage = ""

                        Task { @MainActor in
                            let success = await AuthManager.shared.register(
                                email:    email,
                                password: password,
                                fullName: fullName
                            )
                            isLoading = false
                            if success {
                                isLoggedIn = true
                            } else {
                                errorMessage = AuthManager.shared.errorMessage ?? "Registrasi gagal"
                            }
                        }
                    }
                    .opacity(isAgreed ? 1.0 : 0.6)
                    .disabled(!isAgreed || isLoading)
                    .padding(.top, 4)
                }
                .padding(.horizontal, 24)

                HStack(spacing: 4) {
                    Text("Sudah punya akun?").font(.system(size: 15)).foregroundColor(Color(.systemGray))
                    Button { showRegister = false } label: {
                        Text("Masuk sekarang").font(.system(size: 15)).foregroundColor(.brandPurple)
                    }
                }
                .padding(.top, 24).padding(.bottom, 48)
            }
        }
        .background(Color.white.ignoresSafeArea())
    }
}

#Preview {
    RegisterView(showRegister: .constant(true), isLoggedIn: .constant(false))
}
