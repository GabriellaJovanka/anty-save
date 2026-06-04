import SwiftUI

struct KebijakanPrivasiView: View {
    @Environment(\.dismiss) var dismiss

    private let items: [(title: String, body: String)] = [
        ("1. Informasi yang Kami Kumpulkan",
         "Kami mengumpulkan informasi yang Anda berikan secara langsung seperti nama, email, dan data transaksi keuangan yang Anda masukkan ke dalam aplikasi."),
        ("2. Penggunaan Informasi",
         "Data Anda digunakan untuk menyediakan fitur aplikasi, meningkatkan layanan industri. Kami menerapkan langkah-langkah teknis dan organisasi untuk mendukung keamanan akun Anda."),
        ("3. Penyimpanan & Keamanan",
         "Data disimpan dengan enkripsi standar industri. Kami menerapkan langkah-langkah teknis dan organisasi untuk melindungi informasi Anda dari akses tidak sah."),
        ("4. Berbagi Informasi",
         "Kami tidak menjual atau menyewakan data pribadi Anda kepada pihak ketiga. Data hanya dibagikan jika diwajibkan oleh hukum atau peraturan yang berlaku."),
        ("5. Hak Pengguna",
         "Anda berhak mengakses, memperbaiki, atau menghapus data pribadi Anda kapan saja melalui menu Pengaturan atau dengan menghubungi tim dukungan kami."),
        ("6. Cookie & Pelacakan",
         "Kami menggunakan data analitik anonim untuk memahami cara penggunaan aplikasi dan meningkatkan pengalaman pengguna secara keseluruhan."),
        ("7. Perubahan Kebijakan",
         "Perubahan kebijakan privasi ini akan diberitahukan melalui notifikasi aplikasi. Penggunaan berkelanjutan berarti Anda menyetujui kebijakan yang diperbarui."),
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

                    // Footer contact
                    VStack(spacing: 4) {
                        Text("Pertanyaan? Hubungi kami di")
                            .font(.system(size: 13))
                            .foregroundColor(.labelGray)
                        if let url = URL(string: "mailto:privacy@antysave.id") {
                            Link("privacy@antysave.id", destination: url)
                                .font(.system(size: 14, weight: .medium))
                                .foregroundColor(.brandPurple)
                        }
                    }
                    .padding(.top, 24)
                    .padding(.bottom, 40)
                }
                .padding(.horizontal, 16)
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
                    Text("Kebijakan Privasi")
                        .font(.system(size: 17, weight: .semibold))
                }
            }
        }
    }
}

#Preview {
    KebijakanPrivasiView()
}
