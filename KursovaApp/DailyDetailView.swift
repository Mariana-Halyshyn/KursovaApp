import SwiftUI

struct DailyDetailView: View {

    let dayForecast: [ForecastEntry]
    let dayName: String

    private func getBackgroundGradient() -> [Color] {
        [
            Color(red: 0.2, green: 0.3, blue: 0.6),
            Color(red: 0.4, green: 0.6, blue: 0.9)
        ]
    }

    var body: some View {
        ZStack {
            LinearGradient(
                gradient: Gradient(colors: getBackgroundGradient()),
                startPoint: .top,
                endPoint: .bottom
            )
            .ignoresSafeArea()

            ScrollView {
                VStack(spacing: 8) {
                    ForEach(dayForecast, id: \.dt) { item in
                        DetailedForecastRow(item: item)
                    }
                }
                .padding()
            }
            .scrollBounceBehavior(.basedOnSize)
        }
        .foregroundColor(.white)
        .shadow(color: .black.opacity(0.4), radius: 3, x: 0, y: 1)
        .navigationTitle(dayName)
        .navigationBarTitleDisplayMode(.inline)
    }
}
