//
//  SearchCityListViewModel.swift
//  TravelScheduleApp
//
//  Created by Данил on 30/11/2026.
//

import Combine
import Foundation

final class SearchCityListViewModel: ObservableObject {
  @Published private var cities: [CityModel] = []
  @Published var searchText: String = ""
  @Published var error: ErrorState? = nil // В дальнейшем будет зависить от работы с сетью, а пока нужно вручную указать тип ошибки
  
  let option: SeatchCityOption
  var cityTitles: [String] {
    let titles = cities.map(\.title)
    guard !searchText.isEmpty else { return titles }
    return titles.filter { $0.localizedCaseInsensitiveContains(searchText) }
  }
  
  private(set) weak var delegate: SearchListViewModelDelegate?
  private let service: AllStationsServiceProtocol
  
  init(delegate: SearchListViewModelDelegate?, option: SeatchCityOption, service: AllStationsServiceProtocol) {
    self.delegate = delegate
    self.option = option
    self.service = service
    Task {
      await makeCities()
    }
  }
  
  func didTapRow(cityTitle: String) -> [StationModel] {
    return cities.first { $0.title == cityTitle }?.stations ?? []
  }
  
  private func makeCities() async {
    cities = (try? await service.getAllStations())?.citiesWithStations() ?? []
  }
}
