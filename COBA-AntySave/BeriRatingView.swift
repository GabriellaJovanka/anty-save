import SwiftUI

struct BeriRatingView: View {
    @Environment(\.dismiss) var dismiss
    @State private var selectedRating: Int = 0
    @State private var reviewText: String = ""
    @State private var showThankYou: Bool = false

    var body: some View {
        NavigationStack {
            ScrollView(showsIndicators: false) {
                VStack(spacing: 32) {

                    // MARK: App Icon + Title
                    VStack(spacing: 12) {
                        AppLogoView(size: 80)
                        Text("AntySave")
                            .font(.system(size: 22, weight: .bold))
                            .foregroundColor(.textPrimary)
                        Text("Bagaimana pengalamanmu\nmenggunakan AntySave?")
                            .font(.system(size: 14))
                            .foregroundColor(.labelGray)
                            .multilineTextAlignment(.center)
                    }
                    .padding(.top, 32)

                    // MARK: Star Rating
                    HStack(spacing: 12) {
                        ForEach(1...5, id: \.self) { star in
                            Button {
                                selectedRating = star
                            } label: {
                                Image(systemName: star <= selectedRating ? "star.fill" : "star")
                                    .font(.system(size: 36))
                                    .foregroundColor(star <= selectedRating ? .brandPurple : Color(.systemGray4))
                                    .animation(.spring(response: 0.3), value: selectedRating)
                            }
                        }
                    }

                    // MARK: Ulasan Section
                    VStack(alignment: .leading, spacing: 8) {
                        SectionLabel(text: "ULASAN (OPSIONAL)")

                        ZStack(alignment: .topLeading) {
                            RoundedRectangle(cornerRadius: 14)
                                .fill(Color.white)
                                .overlay(
                                    RoundedRectangle(cornerRadius: 14)
                                        .stroke(Color.cardBorder, lineWidth: 1)
                                )
                                .frame(minHeight: 120)

                            TextEditor(text: $reviewText)
                                .font(.system(size: 15))
                                .foregroundColor(.textPrimary)
                                .padding(12)
                                .frame(minHeight: 120)
                                .background(Color.clear)

                            if reviewText.isEmpty {
                                Text("Ceritakan pengalamanmu menggunakan AntySave")
                                    .font(.system(size: 15))
                                    .foregroundColor(Color(.systemGray3))
                                    .padding(.horizontal, 16)
                                    .padding(.vertical, 20)
                                    .allowsHitTesting(false)
                            }
                        }
                    }
                    .padding(.horizontal, 16)

                    // MARK: Beri Rating di section
                    VStack(alignment: .leading, spacing: 8) {
                        SectionLabel(text: "BERI RATING DI")

                        HStack {
                            RoundedRectangle(cornerRadius: 10)
                                .fill(LinearGradient.brand)
                                .frame(width: 44, height: 44)
                                .overlay(
                                    Image(systemName: "ant.fill")
                                        .font(.system(size: 20))
                                        .foregroundColor(.white)
                                )

                            VStack(alignment: .leading, spacing: 2) {
                                Text("App Store")
                                    .font(.system(size: 15, weight: .semibold))
                                    .foregroundColor(.textPrimary)
                                Text("iOS & iPadOS")
                                    .font(.system(size: 13))
                                    .foregroundColor(.labelGray)
                            }
                            Spacer()
                            Image(systemName: "chevron.right")
                                .font(.system(size: 14))
                                .foregroundColor(Color(.systemGray3))
                        }
                        .padding(.horizontal, 16)
                        .padding(.vertical, 14)
                        .background(Color.white)
                        .cornerRadius(16)
                        .overlay(RoundedRectangle(cornerRadius: 16).stroke(Color.cardBorder, lineWidth: 1))
                    }
                    .padding(.horizontal, 16)

                    Spacer(minLength: 24)
                }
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
                    Text("Beri Rating")
                        .font(.system(size: 17, weight: .semibold))
                }
            }
            .safeAreaInset(edge: .bottom) {
                Button {
                    showThankYou = true
                } label: {
                    Text("Kirim Ulasan")
                        .font(.system(size: 16, weight: .bold))
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 18)
                        .background(
                            selectedRating > 0
                                ? AnyView(LinearGradient.brandHorizontal)
                                : AnyView(Color.gray.opacity(0.35))
                        )
                        .cornerRadius(16)
                }
                .disabled(selectedRating == 0)
                .padding(.horizontal, 16)
                .padding(.bottom, 32)
                .padding(.top, 8)
                .background(Color(hex: "#F5F5F8"))
            }
            .alert("Terima Kasih! 🎉", isPresented: $showThankYou) {
                Button("OK") { dismiss() }
            } message: {
                Text("Ulasan kamu sangat berarti bagi kami untuk terus berkembang.")
            }
        }
    }
}

#Preview {
    BeriRatingView()
}
