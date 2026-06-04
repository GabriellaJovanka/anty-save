import SwiftUI

struct RootView: View {
    @State private var isLoggedIn = false
    @State private var showRegister = false

    var body: some View {
        Group {
            if isLoggedIn {
                MainTabView(isLoggedIn: $isLoggedIn)
            } else if showRegister {
                RegisterView(showRegister: $showRegister, isLoggedIn: $isLoggedIn)
            } else {
                LoginView(showRegister: $showRegister, isLoggedIn: $isLoggedIn)
            }
        }
        .animation(.spring(response: 0.4, dampingFraction: 0.85), value: isLoggedIn)
        .animation(.spring(response: 0.4, dampingFraction: 0.85), value: showRegister)
    }
}
