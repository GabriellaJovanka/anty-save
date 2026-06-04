import SwiftUI

struct LoginView: View {
    @Binding var showRegister: Bool
    @Binding var isLoggedIn: Bool

    @State private var email       = ""
    @State private var password     = ""
    @State private var isLoading    = false
    @State private var errorMessage = ""

    var body: some View {
        ScrollView(showsIndicators: false) {
            VStack(spacing: 0) {

                // MARK: Header
                VStack(spacing: 10) {
                    AppLogoView(size: 100)
                        .padding(.top, 60)
                    Text("antySave")
                        .font(.system(size: 26, weight: .bold))
                        .foregroundColor(.textPrimary)
                    Text("Selamat datang kembali!")
                        .font(.system(size: 15))
                        .foregroundColor(.labelGray)
                }
                .padding(.bottom, 48)

                // MARK: Form
                VStack(spacing: 20) {
                    VStack(alignment: .leading, spacing: 8) {
                        SectionLabel(text: "EMAIL")
                        PlainTextField(placeholder: "nama@gmail.com", text: $email, keyboardType: .emailAddress)
                    }
                    VStack(alignment: .leading, spacing: 8) {
                        SectionLabel(text: "PASSWORD")
                        PlainTextField(placeholder: "Masukkan password", text: $password, isSecure: true)
                    }

                    if !errorMessage.isEmpty {
                        Text(errorMessage)
                            .font(.system(size: 13))
                            .foregroundColor(.red)
                            .frame(maxWidth: .infinity, alignment: .leading)
                    }

                    GradientButton(title: isLoading ? "Memproses..." : "Masuk") {
                        guard !email.isEmpty, !password.isEmpty else {
                            errorMessage = "Email dan password tidak boleh kosong"
                            return
                        }
                        isLoading    = true
                        errorMessage = ""

                        Task { @MainActor in
                            let success = await AuthManager.shared.login(email: email, password: password)
                            isLoading   = false
                            if success {
                                isLoggedIn = true
                            } else {
                                errorMessage = AuthManager.shared.errorMessage ?? "Login gagal"
                            }
                        }
                    }
                    .padding(.top, 8)
                    .disabled(isLoading)

                    Button(action: {}) {
                        Text("Lupa password?")
                            .font(.system(size: 15))
                            .foregroundColor(.brandPurple)
                    }
                    .padding(.top, 2)
                }
                .padding(.horizontal, 28)

                HStack(spacing: 4) {
                    Text("Belum punya akun?")
                        .font(.system(size: 15))
                        .foregroundColor(Color(.systemGray))
                    Button { showRegister = true } label: {
                        Text("Daftar sekarang")
                            .font(.system(size: 15))
                            .foregroundColor(.brandPurple)
                    }
                }
                .padding(.top, 24)
                .padding(.bottom, 48)
            }
        }
        .background(Color.white.ignoresSafeArea())
    }
}

#Preview {
    LoginView(showRegister: .constant(false), isLoggedIn: .constant(false))
}
