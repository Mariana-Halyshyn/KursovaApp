//
import Foundation
   

struct GeoCoordinates: Decodable {
    let lon: Double
    let lat: Double
}

struct WindInfo: Decodable {
    let speed: Double?
    let deg: Int?
}

struct CloudInfo: Decodable {
    let all: Int
}

struct SysInfo: Decodable {
    let country: String
    let sunrise: Int
    let sunset: Int
}

struct PrimaryWeather: Decodable {
    let temp: Double
    let tempMin: Double
    let tempMax: Double
    let humidity: Int
    let pressure: Int
    
    enum CodingKeys: String, CodingKey {
        case temp, humidity, pressure
        case tempMin = "temp_min"
        case tempMax = "temp_max"
    }
    
    var temperatureString: String {
        return String(format: "%.0f°C", temp)
    }
}

struct WeatherDesc: Decodable {
    let main: String
    let description: String
    let icon: String
    
    var iconURL: URL? {
        Constants.iconURL(iconCode: icon)
    }
}

struct NowWeatherResponse: Decodable {
    let coord: GeoCoordinates
    let weather: [WeatherDesc]
    let base: String
    let main: PrimaryWeather
    let visibility: Int?
    let wind: WindInfo?
    let clouds: CloudInfo?
    let dt: Int
    let sys: SysInfo
    let timezone: Int
    let id: Int
    let name: String
    let cod: Int
}

 
struct ForecastListResponse: Decodable {
    let list: [ForecastEntry]
}

struct ForecastEntry: Decodable {
    let dt: Int
    let main: PrimaryWeather
    let weather: [WeatherDesc]
    
    var date: Date { Date(timeIntervalSince1970: TimeInterval(dt)) }
    
    var fullDayName: String {
        let formatter = DateFormatter()
        formatter.dateFormat = "EEEE"
        formatter.locale = Locale(identifier: "uk_UA")
        return formatter.string(from: date).capitalized
    }
    
    var dayOfWeekShort: String {
        let formatter = DateFormatter()
        formatter.dateFormat = "EEE"
        formatter.locale = Locale(identifier: "uk_UA")
        return formatter.string(from: date).capitalized
    }
    
    var shortDateString: String {
        let formatter = DateFormatter()
        formatter.dateFormat = "d MMM"
        formatter.locale = Locale(identifier: "uk_UA")
        return formatter.string(from: date)
    }
}
