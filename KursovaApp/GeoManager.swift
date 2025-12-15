//локація
import Foundation
import Combine
import CoreLocation

enum LocationError: Error {
    case accessDenied
    case failed
}

final class GeoManager: ObservableObject {

    func requestLocation(
        completion: @escaping (Result<CLLocationCoordinate2D, LocationError>) -> Void
    ) {
        completion(.failure(.accessDenied))
    }
}
