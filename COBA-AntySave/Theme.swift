import SwiftUI

// MARK: - Brand Colors & Gradients
extension Color {
    static let brandPurple  = Color(hex: "#7B6EF6")
    static let brandViolet  = Color(hex: "#9B84F7")
    static let brandPink    = Color(hex: "#C084FC")
    static let inputBg      = Color(hex: "#F2F2F5")
    static let labelGray    = Color(hex: "#8E8E9A")
    static let textPrimary  = Color(hex: "#1C1C1E")
    static let incomeGreen  = Color(hex: "#34C759")
    static let expenseRed   = Color(hex: "#FF3B30")
    static let cardBorder   = Color(hex: "#E5E5EA")

    init(hex: String) {
        let hex = hex.trimmingCharacters(in: CharacterSet.alphanumerics.inverted)
        var int: UInt64 = 0
        Scanner(string: hex).scanHexInt64(&int)
        let a, r, g, b: UInt64
        switch hex.count {
        case 6: (a, r, g, b) = (255, int >> 16, int >> 8 & 0xFF, int & 0xFF)
        case 8: (a, r, g, b) = (int >> 24, int >> 16 & 0xFF, int >> 8 & 0xFF, int & 0xFF)
        default: (a, r, g, b) = (255, 0, 0, 0)
        }
        self.init(.sRGB,
                  red: Double(r) / 255,
                  green: Double(g) / 255,
                  blue: Double(b) / 255,
                  opacity: Double(a) / 255)
    }
}

extension LinearGradient {
    static let brand = LinearGradient(
        colors: [Color(hex: "#7B6EF6"), Color(hex: "#A87CF8"), Color(hex: "#C084FC")],
        startPoint: .topLeading,
        endPoint: .bottomTrailing
    )
    static let brandHorizontal = LinearGradient(
        colors: [Color(hex: "#6D61F5"), Color(hex: "#9B7CF7")],
        startPoint: .leading,
        endPoint: .trailing
    )
    static let cardGradient = LinearGradient(
        colors: [Color(hex: "#7B6EF6"), Color(hex: "#9E85F5"), Color(hex: "#C084FC")],
        startPoint: .topLeading,
        endPoint: .bottomTrailing
    )
}

// MARK: - Shared Components

struct AppLogoView: View {
    var size: CGFloat = 96
    var body: some View {
        ZStack {
            RoundedRectangle(cornerRadius: size * 0.24)
                .fill(LinearGradient.brand)
                .frame(width: size, height: size)
            Image(systemName: "ant.fill")
                .resizable()
                .scaledToFit()
                .foregroundColor(.white)
                .frame(width: size * 0.55, height: size * 0.55)
        }
        .shadow(color: Color.brandPurple.opacity(0.35), radius: 16, x: 0, y: 8)
    }
}

struct GradientButton: View {
    var title: String
    var action: () -> Void
    var isDisabled: Bool = false
    var body: some View {
        Button(action: action) {
            Text(title)
                .font(.system(size: 16, weight: .bold))
                .foregroundColor(.white)
                .frame(maxWidth: .infinity)
                .padding(.vertical, 18)
                .background(
                    isDisabled
                    ? AnyView(Color.gray.opacity(0.4))
                    : AnyView(LinearGradient.brandHorizontal)
                )
                .cornerRadius(16)
                .shadow(color: Color.brandPurple.opacity(isDisabled ? 0 : 0.35), radius: 10, x: 0, y: 5)
        }
        .disabled(isDisabled)
    }
}

struct CircleIconButton: View {
    var systemImage: String
    var action: () -> Void = {}
    var body: some View {
        Button(action: action) {
            Image(systemName: systemImage)
                .font(.system(size: 16, weight: .semibold))
                .foregroundColor(.white)
                .frame(width: 40, height: 40)
                .background(Color.brandPurple)
                .clipShape(Circle())
        }
    }
}

struct SectionLabel: View {
    var text: String
    var body: some View {
        Text(text)
            .font(.system(size: 12, weight: .semibold))
            .tracking(1.2)
            .foregroundColor(.labelGray)
    }
}

struct PlainTextField: View {
    var placeholder: String
    @Binding var text: String
    var isSecure: Bool = false
    var keyboardType: UIKeyboardType = .default
    @State private var revealed = false

    var body: some View {
        ZStack(alignment: .trailing) {
            Group {
                if isSecure && !revealed {
                    SecureField(placeholder, text: $text)
                } else {
                    TextField(placeholder, text: $text)
                        .autocapitalization(.none)
                        .keyboardType(keyboardType)
                }
            }
            .padding(.horizontal, 16)
            .padding(.vertical, 17)
            .padding(.trailing, isSecure ? 44 : 0)
            .background(Color.inputBg)
            .cornerRadius(14)
            .font(.system(size: 16))

            if isSecure {
                Button { revealed.toggle() } label: {
                    Image(systemName: revealed ? "eye.slash" : "eye")
                        .foregroundColor(.labelGray)
                        .padding(.trailing, 16)
                }
            }
        }
    }
}

struct OutlinedTextField: View {
    var placeholder: String
    @Binding var text: String
    var isSecure: Bool = false

    @State private var revealed = false

    var body: some View {
        ZStack(alignment: .trailing) {
            Group {
                if isSecure && !revealed {
                    SecureField(placeholder, text: $text)
                } else {
                    TextField(placeholder, text: $text)
                        .autocapitalization(.none)
                }
            }
            .padding(.horizontal, 16)
            .padding(.vertical, 17)
            .padding(.trailing, isSecure ? 44 : 0)
            .background(Color.white)
            .cornerRadius(10)
            .overlay(
                RoundedRectangle(cornerRadius: 10)
                    .stroke(Color.cardBorder, lineWidth: 1.5)
            )
            .font(.system(size: 16))

            if isSecure {
                Button { revealed.toggle() } label: {
                    Image(systemName: revealed ? "eye.slash" : "eye")
                        .foregroundColor(.labelGray)
                        .padding(.trailing, 16)
                }
            }
        }
    }
}
