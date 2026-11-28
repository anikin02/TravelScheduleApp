//
//  MainViewModel.swift
//  TravelScheduleApp
//
//  Created by Данил on 28/11/2026.
//

import Combine

final class MainViewModel: ObservableObject {
  @Published private(set) var stationFromSelected: StationModel?
  @Published private(set) var stationToSelected: StationModel?
  
  var fromText: String { text(for: stationFromSelected) }
  var toText: String { text(for: stationToSelected) }
  
  func selectFrom(_ station: StationModel) {
    stationFromSelected = station
  }
  
  func selectTo(_ station: StationModel) {
    stationToSelected = station
  }
  
  func swap() {
    (stationFromSelected, stationToSelected) = (stationToSelected, stationFromSelected)
  }
  
  func showButtonSearch() -> Bool {
    fromText != "" && toText != ""
  }
  
  private func text(for station: StationModel?) -> String {
    guard let station else { return "" }
    return "\(station.cityTitle) (\(station.title))"
  }
}
