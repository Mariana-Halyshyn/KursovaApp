import SwiftUI

struct ContentView: View {
    @StateObject var weatherVM = WeatherViewModel()
    @StateObject var favoritesVM = FavoritesViewModel()
    @State private var isFavoritesActive: Bool = false

    var body: some View {
        NavigationStack {
            WeatherDetailView(viewModel: weatherVM, favoritesVM: favoritesVM)
                .navigationBarTitleDisplayMode(.inline)
                .toolbar {
                    ToolbarItem(placement: .navigationBarTrailing) {
                        Button {
                            isFavoritesActive = true
                        } label: {
                            HStack(spacing: 6) {
                                Image(systemName: "list")
                                Text("Улюблені")
                            }
                        }
                    }
                }
                .navigationDestination(isPresented: $isFavoritesActive) {
                    FavoritesView(
                        favoritesVM: favoritesVM,
                        weatherVM: weatherVM,
                        onCitySelect: { selectedCity in
                            weatherVM.fetchWeather(city: selectedCity)
                            isFavoritesActive = false
                        },
                        onToggleSection: { idx in
                            if idx == 0 {
                                isFavoritesActive = false
                            }
                        }
                    )
                }
        }
        .onAppear {
            if weatherVM.currentWeather == nil {
                weatherVM.fetchWeather(city: "Київ") 
            }
        }
    }
}

#Preview {
    ContentView()
}

