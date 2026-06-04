import SwiftUI

struct KeamananView: View {
    @Environment(\.dismiss) var dismiss
    @State private var currentPassword  = ""
    @State private var newPassword      = ""
    @State private var confirmPassword  = ""

    var body: some View {
        NavigationStack {
            ScrollView(showsIndicators: false) {
                VStack(alignment: .leading, spacing: 0) {

                    // MARK: Header
                    VStack(alignment: .leading, spacing: 6) {
                        Text("Atur Kata Sandi")
                            .font(.system(size: 18, weight: .bold))
                            .foregroundColor(.textPrimary)
                        Text("Untuk keamanan akun Anda, mohon untuk tidak menyebarkan password Anda ke orang lain.")
                            .font(.system(size: 14))
                            .foregroundColor(.labelGray)
                            .fixedSize(horizontal: false, vertical: true)
                    }
                    .padding(.horizontal, 20)
                    .padding(.top, 24)
                    .padding(.bottom, 24)

                    // MARK: Form
                    VStack(alignment: .leading, spacing: 20) {

                        // Kata sandi saat ini
                        VStack(alignment: .leading, spacing: 6) {
                            Text("Kata sandi saat ini")
                                .font(.system(size: 15))
                                .foregroundColor(.textPrimary)
                            OutlinedTextField(
                                placeholder: "Silahkan Masukkan kata sandi saat ini",
                                text: $currentPassword,
                                isSecure: true
                            )
                        }

                        // Kata sandi baru
                        VStack(alignment: .leading, spacing: 6) {
                            Text("Kata sandi baru")
                                .font(.system(size: 15))
                                .foregroundColor(.textPrimary)
                            OutlinedTextField(
                                placeholder: "Silahkan masukkan kata sandi baru",
                                text: $newPassword,
                                isSecure: true
                            )
                            VStack(alignment: .leading, spacing: 2) {
                                Text("Antara 8-20 karakter")
                                    .font(.system(size: 12))
                                    .foregroundColor(.labelGray)
                                Text("Gunakan kombinasi angka dan huruf")
                                    .font(.system(size: 12))
                                    .foregroundColor(.labelGray)
                            }
                        }

                        // Konfirmasi kata sandi baru
                        VStack(alignment: .leading, spacing: 6) {
                            Text("Konfirmasi sandi baru")
                                .font(.system(size: 15))
                                .foregroundColor(.textPrimary)
                            OutlinedTextField(
                                placeholder: "Silahkan konfirmasi kata sandi baru",
                                text: $confirmPassword,
                                isSecure: true
                            )
                        }
                    }
                    .padding(.horizontal, 20)

                    Spacer(minLength: 60)

                    // MARK: Submit Button
                    Button(action: { dismiss() }) {
                        Text("UBAH KATA SANDI SAYA")
                            .font(.system(size: 15, weight: .bold))
                            .tracking(0.3)
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 18)
                            .background(LinearGradient.brandHorizontal)
                            .cornerRadius(16)
                    }
                    .padding(.horizontal, 20)
                    .padding(.bottom, 48)
                    .padding(.top, 32)
                }
            }
            .background(Color.white.ignoresSafeArea())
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
                    Text("Keamanan")
                        .font(.system(size: 17, weight: .bold))
                }
            }
        }
    }
}

#Preview {
    KeamananView()
}
