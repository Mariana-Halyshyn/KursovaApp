import Foundation

struct Constants {
    static let baseURL = "https://api.openweathermap.org/data/2.5/"
    static let apiKey = "480936d07fc6be7125e719a8597b7135" // ключ
    static let units = "metric"
    
    static func iconURL(iconCode: String) -> URL? {
        return URL(string: "https://openweathermap.org/img/wn/\(iconCode)@2x.png")
    }
}
