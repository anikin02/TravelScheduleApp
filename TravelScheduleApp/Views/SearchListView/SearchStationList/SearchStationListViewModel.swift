//
//  SearchStationListViewModel.swift
//  TravelScheduleApp
//
//  Created by Данил on 30/11/2026.
//

import Combine
import Foundation

final class SearchStationListViewModel: ObservableObject {
  @Published var searchText: String = ""
  @Published var error: ErrorState? = nil // В дальнейшем будет зависить от работы с сетью, а пока нужно вручную указать тип ошибки
  
  var stationTitles: [String] {
    let titles = stations.map(\.title)
    guard !searchText.isEmpty else { return titles }
    return titles.filter { $0.localizedCaseInsensitiveContains(searchText) }
  }
  @Published private var stations: [StationModel] = []
  private let option: SeatchCityOption
  private weak var delegate: SearchListViewModelDelegate?
  
  init(delegate: SearchListViewModelDelegate?, option: SeatchCityOption, stations: [StationModel]) {
    self.delegate = delegate
    self.option = option
    self.stations = stations
  }
  
  func didTapRow(stationTitle: String) {
    guard let station = (stations.first { $0.title == stationTitle }) else {
      return }
    delegate?.didStationSelected(station: station, option: option)
  }
  
  func makeTitleString(from title: String) -> String {
    guard let match = title.firstMatch(of: /\((.+?)\)/) else { return title }
    return String(match.1)
  }
}
