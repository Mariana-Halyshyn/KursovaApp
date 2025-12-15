//відображення погоди 
import SwiftUI

struct WeatherIcon: View {
    let url: URL?
    
    var body: some View {
        Group {
            if let url = url {
                AsyncImage(url: url) { phase in
                    if let image = phase.image {
                        image.resizable().frame(width: 30, height: 30)
                    } else {
                        ProgressView().frame(width: 30, height: 30).tint(.white)
                    }
                }
            }
        }
    }
}

struct DetailedForecastRow: View {
    let item: ForecastEntry
    
    var timeString: String {
        let formatter = DateFormatter()
        formatter.locale = Locale(identifier: "uk_UA")
        formatter.dateFormat = "HH:mm"
        return formatter.string(from: item.date)
    }
    
    var body: some View {
        HStack(spacing: 15) {
            Text(timeString)
                .frame(width: 50, alignment: .leading)
                .bold()
            
            WeatherIcon(url: item.weather.first?.iconURL)
            
            Text(item.weather.first?.description.capitalized ?? "---")
                .frame(maxWidth: .infinity, alignment: .leading)
            
            Text(item.main.temperatureString)
                .font(.body)
                .bold()
                .frame(width: 50, alignment: .trailing)
        }
        .padding()
        .background(Color.black.opacity(0.5))
        .cornerRadius(10)
        .foregroundColor(.white)
    }
}
