//
//  SearchRouteListViewModel.swift
//  TravelScheduleApp
//
//  Created by Данил on 07/12/2026.
//

import Combine
import Foundation

final class SearchRouteListViewModel: ObservableObject {
  var titleText: String {
    "\(from.title) → \(to.title)"
  }
  @Published var isFilter: Bool = false
  @Published private(set) var visibleRoutes: [RouteCellModel] = []
  @Published var error: ErrorState? = nil // В дальнейшем будет зависить от работы с сетью, а пока нужно вручную указать тип ошибки
  private var allRoutes: [RouteCellModel] = []
  private let from: StationModel
  private let to: StationModel
  private let scheduleService: ScheduleBetweenStationsServiceProtocol
  private let carrierService: CarrierInfoServiceProtocol
  private var isLoaded: Bool = false
  private(set) var filter: RoutesFilter? = nil
  
  init(from: StationModel,
       to: StationModel,
       scheduleService: ScheduleBetweenStationsServiceProtocol,
       carrierService: CarrierInfoServiceProtocol) {
    self.to = to
    self.from = from
    self.scheduleService = scheduleService
    self.carrierService = carrierService
  }
  
  func load() async {
    if !isLoaded {
      isLoaded = true
      do {
        let result = try await scheduleService.getSchedule(from: from.id,
                                                           to: to.id,
                                                           date: nil,
                                                           transportTypes: nil,
                                                           transfers: true)
        allRoutes = (result.segments ?? [])
          .map(RouteCellModel.init(segment:))
          .sorted { $0.departureDate < $1.departureDate }
      } catch {
        return
      }
      
      await loadInfo()
      
      visibleRoutes = allRoutes
    }
  }
  
  private func loadInfo() async {
    let codes = Set(allRoutes.compactMap(\.carrierCode))
    var carriers: [Int: CarrierModel] = [:]
    
    for code in codes {
      guard
        let info = try? await carrierService.getCarrierInfo(code: String(code), system: "yandex"),
        let carrier = info.carrier
          else { continue }
      
      let logoURL = carrier.logo
        .flatMap(URL.init(string:))
        .flatMap { $0.scheme?.hasPrefix("http") == true ? $0 : nil }
      
      carriers[code] = CarrierModel(
        title: carrier.title ?? "",
        email: carrier.email ?? "",
        phoneNumber: carrier.phone ?? "",
        logoURL: logoURL
      )
    }
    
    for index in allRoutes.indices {
      guard
        let code = allRoutes[index].carrierCode,
        let model = carriers[code]
          else { continue }
      
      allRoutes[index].carrier = model
      
      if allRoutes[index].carrierLogoURL == nil {
        allRoutes[index].carrierLogoURL = model.logoURL
      }
    }
  }
}

extension SearchRouteListViewModel: FilterDelegate {
  func routesFilter(_ filter: RoutesFilter) {
    self.filter = filter
    isFilter = filter.isActive
    visibleRoutes = allRoutes.filter(filter.matches)
  }
}

extension RoutesFilter {
  func matches(_ route: RouteCellModel) -> Bool {
    if !departureTimes.isEmpty,
       !departureTimes.contains(where: { $0.contains(hour: route.departureHour) }) {
      return false
    }
    if transfers == .no, route.transferText != nil { return false }
    return true
  }
}
