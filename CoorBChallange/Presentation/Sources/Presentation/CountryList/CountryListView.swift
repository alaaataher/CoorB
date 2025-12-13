import SwiftUI

public struct CountryListView: View {
    
    private var locationManager = LocationManager()
    private let container: AppContainer
    @State private var showingAddCountry = false
    @State private var viewModel: CountryListViewModel
    @State private var showAlert = false
    @State private var errorMessage = ""
    
    public init(container: AppContainer,
                viewModel: CountryListViewModel) {
        self.viewModel = viewModel
        self.container = container
    }
    
    public var body: some View {
        NavigationStack {
            ZStack {
                List {
                    ForEach(viewModel.countries) { country in
                        NavigationLink(value: country) {
                            Text(country.name).padding(.vertical, 8)
                        }
                    }
                    .onDelete { index in
                        viewModel.deleteCountry(at: index)
                    }
                }
                .navigationTitle("Countries")
                .navigationDestination(for: CountryUIModel.self) { country in
                    CountryDetailView(country: country)
                }
                .toolbar {
                    ToolbarItem(placement: .topBarTrailing) {
                        Button {
                            if viewModel.canAddMoreCountries() {
                                showingAddCountry = true
                            }
                        } label: {
                            Image(systemName: "plus")
                        }
                    }
                }
                if case .loading = viewModel.loadingState {
                    ProgressView("Loading...")
                        .padding(16)
                        .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 12))
                }
            }
        }
        .task {
            locationManager.requestLocation()
        }
        .onChange(of: viewModel.loadingState) { oldValue, newValue in
            if case .failure(let message) = newValue {
                errorMessage = message
                showAlert = true
            }
        }
        .onChange(of: locationManager.country, { oldValue, newValue in
            guard let country = newValue else { return }
            viewModel.fetchCountry(by: country)
        })
        .sheet(isPresented: $showingAddCountry) {
            AddCountryView(countryList: $viewModel.countries, viewModel: container.makeAddCountryViewModel())
        }
        .alert("Error", isPresented: $showAlert) {
            Button("OK", role: .cancel) { }
        } message: {
            Text(errorMessage)
        }
        
    }
}
