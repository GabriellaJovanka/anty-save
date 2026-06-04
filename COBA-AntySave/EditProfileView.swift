import SwiftUI

struct EditProfileView: View {
    @Environment(\.dismiss) var dismiss
    @State private var namaLengkap = "Erlina Putri Lestari"
    @State private var email       = "erlinaputri@gmail.com"

    var body: some View {
        NavigationStack {
            ScrollView(showsIndicators: false) {
                VStack(spacing: 0) {

                    // MARK: Profile Banner
                    ZStack {
                        LinearGradient.cardGradient
                            .frame(maxWidth: .infinity)
                            .frame(height: 180)

                        VStack(spacing: 8) {
                            Circle()
                                .fill(Color(.systemGray4))
                                .frame(width: 90, height: 90)
                                .overlay(
                                    Image(systemName: "person.fill")
                                        .font(.system(size: 40))
                                        .foregroundColor(Color(.systemGray2))
                                )

                            Text("Ganti Foto Profile")
                                .font(.system(size: 14))
                                .foregroundColor(.white)
                        }
                    }

                    // MARK: Form
                    VStack(alignment: .leading, spacing: 16) {

                        VStack(alignment: .leading, spacing: 6) {
                            Text("Nama Lengkap")
                                .font(.system(size: 15))
                                .foregroundColor(.textPrimary)
                            OutlinedTextField(placeholder: "Nama Lengkap", text: $namaLengkap)
                        }

                        VStack(alignment: .leading, spacing: 6) {
                            Text("Email")
                                .font(.system(size: 15))
                                .foregroundColor(.textPrimary)
                            OutlinedTextField(placeholder: "Email", text: $email)
                        }
                    }
                    .padding(.horizontal, 20)
                    .padding(.top, 28)

                    // MARK: Simpan Button
                    Button(action: { dismiss() }) {
                        Text("SIMPAN")
                            .font(.system(size: 16, weight: .bold))
                            .tracking(0.5)
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 18)
                            .background(LinearGradient.brandHorizontal)
                            .cornerRadius(16)
                    }
                    .padding(.horizontal, 20)
                    .padding(.top, 32)
                    .padding(.bottom, 48)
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
                    Text("Edit Profile")
                        .font(.system(size: 17, weight: .bold))
                }
            }
        }
    }
}

#Preview {
    EditProfileView()
}
