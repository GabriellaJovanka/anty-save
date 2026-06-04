import SwiftUI
import Charts

struct StatsView: View {
    @State private var selectedPeriod = 1  // 0=Minggu, 1=Bulan, 2=Tahun
    @State private var showSettings = false
    private let periods = ["Minggu", "Bulan", "Tahun"]

    var body: some View {
        VStack(spacing: 0) {

            // MARK: Top Bar
            HStack {
                Text("AntySave")
                    .font(.system(size: 26, weight: .bold))
                    .foregroundColor(.textPrimary)
                Spacer()
                HStack(spacing: 10) {
                    CircleIconButton(systemImage: "bell.fill")
                    CircleIconButton(systemImage: "gearshape.fill") {
                        showSettings = true
                    }
                }
            }
            .padding(.horizontal, 16)
            .padding(.vertical, 14)

            // MARK: Period Selector
            HStack(spacing: 0) {
                ForEach(periods.indices, id: \.self) { i in
                    Button { withAnimation { selectedPeriod = i } } label: {
                        Text(periods[i])
                            .font(.system(size: 15, weight: selectedPeriod == i ? .semibold : .regular))
                            .foregroundColor(selectedPeriod == i ? .textPrimary : .labelGray)
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 9)
                            .background(
                                selectedPeriod == i
                                ? AnyView(Color.white.cornerRadius(10))
                                : AnyView(Color.clear)
                            )
                            .padding(3)
                    }
                }
            }
            .background(Color.inputBg)
            .cornerRadius(12)
            .padding(.horizontal, 16)
            .padding(.bottom, 8)

            ScrollView(showsIndicators: false) {
                if selectedPeriod == 2 {
                    StatsYearView()
                } else {
                    StatsMonthView()
                }
            }
        }
        .background(Color.white)
        .sheet(isPresented: $showSettings) {
            SettingsView(isLoggedIn: .constant(true))
        }
    }
}

// MARK: - Stats Month View (Bulan)
struct StatsMonthView: View {
    private let categories = CategoryStat.samples

    private let donutColors: [Color] = [
        Color(hex: "#7B6EF6"),
        Color(hex: "#FF6B6B"),
        Color(hex: "#4ECDC4"),
        Color(hex: "#FFD93D"),
    ]

    var body: some View {
        VStack(spacing: 16) {

            // Summary card
            VStack(spacing: 0) {
                HStack {
                    Text("Total Pemasukan")
                        .font(.system(size: 14))
                        .foregroundColor(.white.opacity(0.85))
                    Spacer()
                    Text("Rp 8.500.000")
                        .font(.system(size: 15, weight: .semibold))
                        .foregroundColor(.white)
                }
                .padding(.bottom, 8)

                HStack {
                    Text("Total Pengeluaran")
                        .font(.system(size: 14))
                        .foregroundColor(.white.opacity(0.85))
                    Spacer()
                    Text("Rp 4.250.000")
                        .font(.system(size: 15, weight: .semibold))
                        .foregroundColor(.white)
                }

                Divider().background(Color.white.opacity(0.3)).padding(.vertical, 12)

                HStack {
                    Text("Sisa Saldo")
                        .font(.system(size: 14))
                        .foregroundColor(.white.opacity(0.85))
                    Spacer()
                    Text("+ Rp 4.250.000")
                        .font(.system(size: 22, weight: .bold))
                        .foregroundColor(.white)
                }
            }
            .padding(20)
            .background(LinearGradient.cardGradient)
            .cornerRadius(20)
            .padding(.horizontal, 16)

            // Donut chart card
            VStack(alignment: .leading, spacing: 16) {
                HStack {
                    Text("Pengeluaran per\nKategori")
                        .font(.system(size: 16, weight: .bold))
                        .foregroundColor(.textPrimary)
                    Spacer()
                    Text("Jan\n2026")
                        .font(.system(size: 13, weight: .medium))
                        .foregroundColor(.brandPurple)
                        .multilineTextAlignment(.trailing)
                }

                // Donut chart
                ZStack {
                    Chart(Array(categories.enumerated()), id: \.element.id) { idx, cat in
                        SectorMark(
                            angle: .value("Persen", cat.percentage),
                            innerRadius: .ratio(0.6),
                            angularInset: 2
                        )
                        .foregroundStyle(donutColors[idx % donutColors.count])
                    }
                    .frame(height: 200)

                    VStack(spacing: 2) {
                        Text("Total")
                            .font(.system(size: 13))
                            .foregroundColor(.labelGray)
                        Text("Rp 4.2jt")
                            .font(.system(size: 16, weight: .bold))
                            .foregroundColor(.textPrimary)
                    }
                }

                // Legend
                VStack(spacing: 10) {
                    ForEach(Array(categories.enumerated()), id: \.element.id) { idx, cat in
                        HStack(spacing: 10) {
                            Circle()
                                .fill(donutColors[idx % donutColors.count])
                                .frame(width: 12, height: 12)
                            Text(cat.name)
                                .font(.system(size: 14))
                                .foregroundColor(.textPrimary)
                            Spacer()
                            GeometryReader { geo in
                                ZStack(alignment: .leading) {
                                    Capsule()
                                        .fill(Color.inputBg)
                                        .frame(height: 8)
                                    Capsule()
                                        .fill(donutColors[idx % donutColors.count])
                                        .frame(width: geo.size.width * CGFloat(cat.percentage / 100), height: 8)
                                }
                            }
                            .frame(width: 120, height: 8)
                            Text("\(Int(cat.percentage))%")
                                .font(.system(size: 13, weight: .semibold))
                                .foregroundColor(.labelGray)
                                .frame(width: 36, alignment: .trailing)
                        }
                    }
                }
            }
            .padding(20)
            .background(Color.white)
            .cornerRadius(20)
            .overlay(RoundedRectangle(cornerRadius: 20).stroke(Color.cardBorder, lineWidth: 1))
            .padding(.horizontal, 16)

            Spacer(minLength: 100)
        }
        .padding(.top, 8)
    }
}

// MARK: - Stats Year View (Tahun)
struct StatsYearView: View {
    private let trendData = MonthlyTrend.samples

    var body: some View {
        VStack(spacing: 16) {

            // Line chart card
            VStack(alignment: .leading, spacing: 12) {
                HStack {
                    Text("Trend Bulanan 2026")
                        .font(.system(size: 16, weight: .bold))
                        .foregroundColor(.textPrimary)
                    Spacer()
                    Button(action: {}) {
                        Text("Lihat Detail")
                            .font(.system(size: 13))
                            .foregroundColor(.brandPurple)
                    }
                }

                Chart(trendData) { item in
                    LineMark(
                        x: .value("Bulan", item.month),
                        y: .value("Nilai", item.income)
                    )
                    .foregroundStyle(Color.brandPurple)
                    .lineStyle(StrokeStyle(lineWidth: 2))

                    AreaMark(
                        x: .value("Bulan", item.month),
                        y: .value("Nilai", item.income)
                    )
                    .foregroundStyle(
                        LinearGradient(
                            colors: [Color.brandPurple.opacity(0.3), Color.brandPurple.opacity(0.0)],
                            startPoint: .top,
                            endPoint: .bottom
                        )
                    )

                    PointMark(
                        x: .value("Bulan", item.month),
                        y: .value("Nilai", item.income)
                    )
                    .foregroundStyle(Color.brandPurple)
                    .symbolSize(30)
                }
                .chartYAxis {
                    AxisMarks(values: [0, 100, 200, 300, 400]) { val in
                        AxisGridLine()
                        AxisValueLabel()
                    }
                }
                .frame(height: 200)

                // Legend
                HStack(spacing: 16) {
                    HStack(spacing: 6) {
                        Circle().fill(Color.brandPurple).frame(width: 10, height: 10)
                        Text("Pemasukan").font(.system(size: 12)).foregroundColor(.labelGray)
                    }
                    HStack(spacing: 6) {
                        Circle().fill(Color(hex: "#FF6B6B")).frame(width: 10, height: 10)
                        Text("Pengeluaran").font(.system(size: 12)).foregroundColor(.labelGray)
                    }
                }
            }
            .padding(20)
            .background(Color.white)
            .cornerRadius(20)
            .overlay(RoundedRectangle(cornerRadius: 20).stroke(Color.cardBorder, lineWidth: 1))
            .padding(.horizontal, 16)

            // Insight card
            InsightCard(
                icon: "lightbulb.fill",
                title: "Insight Bulan Ini",
                badge: "+15%",
                isPositive: true,
                description: "Pengeluaran kamu bulan ini turun 5% dibanding bulan lalu. Pertahankan! Kategori terbesar adalah Makanan (35%)."
            )

            // Target Saving card
            InsightCard(
                icon: "target",
                title: "Target Saving",
                badge: "85%",
                isPositive: true,
                description: "Kamu sudah mencapai 85% dari target saving bulan ini (Rp 5.000.000). Tinggal Rp 750.000 lagi!"
            )

            // Top Pengeluaran header
            Text("Top Pengeluaran")
                .font(.system(size: 18, weight: .bold))
                .foregroundColor(.textPrimary)
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(.horizontal, 16)

            Spacer(minLength: 100)
        }
        .padding(.top, 8)
    }
}

// MARK: - Insight Card
struct InsightCard: View {
    var icon: String
    var title: String
    var badge: String
    var isPositive: Bool
    var description: String

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack {
                Image(systemName: icon)
                    .font(.system(size: 16))
                    .foregroundColor(.textPrimary)
                Text(title)
                    .font(.system(size: 15, weight: .bold))
                    .foregroundColor(.textPrimary)
                Spacer()
                HStack(spacing: 4) {
                    Image(systemName: "arrow.up.right.square.fill")
                        .font(.system(size: 13))
                        .foregroundColor(isPositive ? .incomeGreen : .expenseRed)
                    Text(badge)
                        .font(.system(size: 13, weight: .semibold))
                        .foregroundColor(isPositive ? .incomeGreen : .expenseRed)
                }
            }
            Text(description)
                .font(.system(size: 13))
                .foregroundColor(.labelGray)
                .fixedSize(horizontal: false, vertical: true)
        }
        .padding(16)
        .background(Color.white)
        .cornerRadius(16)
        .overlay(RoundedRectangle(cornerRadius: 16).stroke(Color.cardBorder, lineWidth: 1))
        .padding(.horizontal, 16)
    }
}

#Preview {
    StatsView()
}
