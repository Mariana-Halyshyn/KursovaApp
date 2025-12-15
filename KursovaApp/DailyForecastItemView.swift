//Відображення погодинного прогнозу
import SwiftUI

struct DailyForecastItemView: View {
    let item: ForecastEntry
    @ObservedObject var viewModel: WeatherViewModel
    @State private var showingDetail = false
    
    var body: some View {
        Button(action: { showingDetail = true }) {
            HStack {
                VStack(alignment: .leading, spacing: 2) {
                    Text(item.dayOfWeekShort).font(.title3).bold()
                    Text(item.shortDateString).font(.body).foregroundColor(.white.opacity(0.8))
                }
                .frame(width: 90, alignment: .leading)
                
                Spacer()
                
                if let url = item.weather.first?.iconURL {
                    AsyncImage(url: url) { phase in
                        if let image = phase.image {
                            image.resizable().frame(width: 50, height: 50)
                        } else {
                            ProgressView().frame(width: 50, height: 50).tint(.white)
                        }
                    }
                }
                
                Spacer()
                
                Text(item.main.temperatureString)
                    .font(.title2).bold().frame(width: 60, alignment: .trailing)
            }
            .foregroundColor(.white)
            .padding(.vertical, 10)
            .padding(.horizontal, 20)
            .background(Color.white.opacity(0.15))
            .cornerRadius(15)
        }
        .sheet(isPresented: $showingDetail) {
            let dateKey = Calendar.current.startOfDay(for: item.date)
            let itemsForDay = viewModel.groupedDailyForecast[dateKey] ?? []
            DailyDetailView(dayForecast: itemsForDay, dayName: item.fullDayName)
        }
    }
}
