import SwiftUI

struct MainTabView: View {
    @Binding var isLoggedIn: Bool
    @StateObject private var transactionStore = TransactionStore()
    @State private var selectedTab = 0
    @State private var showSettings = false
    @State private var showAddTransaction = false

    var body: some View {
        ZStack(alignment: .bottom) {
            TabView(selection: $selectedTab) {
                DashboardView(showAddTransaction: $showAddTransaction)
                    .tag(0)

                StatsView()
                    .tag(1)

                HistoryView(transactionStore: transactionStore)
                    .tag(2)
            }
            .tabViewStyle(DefaultTabViewStyle())

            // Custom Tab Bar
            CustomTabBar(selectedTab: $selectedTab)
        }
        .environmentObject(transactionStore)
        .sheet(isPresented: $showSettings) {
            SettingsView(isLoggedIn: $isLoggedIn)
        }
        .sheet(isPresented: $showAddTransaction) {
            AddTransactionView(transactionStore: transactionStore)
        }
        .ignoresSafeArea(edges: .bottom)
    }
}

// MARK: - Custom Tab Bar
struct CustomTabBar: View {
    @Binding var selectedTab: Int

    var body: some View {
        HStack(spacing: 0) {
            TabBarItem(icon: "diamond.fill", label: "Home",    index: 0, selected: $selectedTab)
            TabBarItem(icon: "circle.fill",  label: "Stats",   index: 1, selected: $selectedTab)
            TabBarItem(icon: "triangle.fill",label: "History", index: 2, selected: $selectedTab)
        }
        .padding(.horizontal, 20)
        .padding(.top, 14)
        .padding(.bottom, 28)
        .background(Color.white)
        .overlay(Divider(), alignment: .top)
    }
}

struct TabBarItem: View {
    var icon: String
    var label: String
    var index: Int
    @Binding var selected: Int

    var isSelected: Bool { selected == index }

    var body: some View {
        Button {
            selected = index
        } label: {
            VStack(spacing: 4) {
                Image(systemName: icon)
                    .font(.system(size: 20))
                    .foregroundColor(isSelected ? .brandPurple : Color(.systemGray3))
                Text(label)
                    .font(.system(size: 11, weight: .medium))
                    .foregroundColor(isSelected ? .brandPurple : Color(.systemGray3))
            }
            .frame(maxWidth: .infinity)
            .padding(.vertical, 6)
            .background(
                isSelected
                ? Color.brandPurple.opacity(0.08)
                : Color.clear
            )
            .cornerRadius(12)
        }
    }
}
