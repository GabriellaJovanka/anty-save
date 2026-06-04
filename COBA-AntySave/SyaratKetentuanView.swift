import SwiftUI

struct SyaratKetentuanView: View {
    @Environment(\.dismiss) var dismiss

    private let items: [(title: String, body: String)] = [
        ("1. Penerimaan Syarat",
         "Dengan menggunakan aplikasi AntySave, Anda menyetujui seluruh syarat dan ketentuan yang berlaku. Jika tidak setuju, harap hentian penggunaan aplikasi."),
        ("2. Penggunaan Aplikasi",
         "AntySave hanya boleh digunakan untuk keperluan pribadi dan non-komersial. Dilarang menggunakannya untuk tujuan ilegal atau merugikan pihak lain."),
        ("3. Akun Pengguna",
         "Anda bertanggung jawab atas keamanan akun dan kata sandi Anda. Segala aktivitas yang terjadi melalui akun Anda menjadi tanggung jawab Anda sepenuhnya."),
        ("4. Data & Privasi",
         "Pengumpulan dan penggunaan data diatur dalam Kebijakan Privasi kami. Dengan menggunakan layanan ini, Anda menyetujui praktik privasi yang telah ditetapkan."),
        ("5. Batasan Tanggung Jawab",
         "AntySave tidak bertanggung jawab atas kerugian finansial akibat keputusan berdasarkan data dalam aplikasi. Aplikasi ini hanya alat bantu pencatatan keuangan."),
        ("6. Penghentian Layanan",
         "Kami berhak menangguhkan atau menghentikan akses Anda jika terbukti melanggar syarat dan ketentuan berlaku tanpa pemberitahuan sebelumnya."),
    ]

    var body: some View {
        NavigationStack {
            ScrollView(showsIndicators: false) {
                VStack(spacing: 0) {
                    Text("Terakhir diperbarui : 1 Januari 2026")
                        .font(.system(size: 13))
                        .foregroundColor(.labelGray)
                        .padding(.top, 16)
                        .padding(.bottom, 20)

                    VStack(spacing: 0) {
                        ForEach(Array(items.enumerated()), id: \.offset) { index, item in
                            VStack(alignment: .leading, spacing: 8) {
                                Text(item.title)
                                    .font(.system(size: 16, weight: .bold))
                                    .foregroundColor(.textPrimary)
                                Text(item.body)
                                    .font(.system(size: 14))
                                    .foregroundColor(.labelGray)
                                    .fixedSize(horizontal: false, vertical: true)
                            }
                            .padding(16)
                            .frame(maxWidth: .infinity, alignment: .leading)

                            if index < items.count - 1 {
                                Divider()
                            }
                        }
                    }
                    .background(Color.white)
                    .cornerRadius(16)
                    .overlay(RoundedRectangle(cornerRadius: 16).stroke(Color.cardBorder, lineWidth: 1))

                    Spacer(minLength: 40)
                }
                .padding(.horizontal, 16)
                .padding(.bottom, 40)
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
                    Text("Syarat & Ketentuan")
                        .font(.system(size: 17, weight: .semibold))
                }
            }
        }
    }
}

#Preview {
    SyaratKetentuanView()
}
