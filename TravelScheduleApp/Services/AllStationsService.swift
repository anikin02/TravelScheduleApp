//
//  AllStationsService.swift
//  TravelScheduleApp
//
//  Created by Данил on 26/11/2026.
//

import Foundation
import OpenAPIRuntime
import OpenAPIURLSession

typealias AllStations = Components.Schemas.AllStationsResponse

protocol AllStationsServiceProtocol {
  func getAllStations() async throws -> AllStations
}

final class AllStationsService: AllStationsServiceProtocol {
  private let client: Client
  private let apikey: String
  private let limit = 50 * 1024 * 1024
  private let jsonDecoder = JSONDecoder()
  
  init(client: Client, apikey: String) {
    self.client = client
    self.apikey = apikey
  }
  
  func getAllStations() async throws -> AllStations {
    let response = try await client.getAllStations(query: .init(apikey: apikey))
    
    let responseBody = try response.ok.body.html
    
    let fullData = try await Data(collecting: responseBody, upTo: limit)
    
    let allStations = try jsonDecoder.decode(AllStations.self, from: fullData)
    
    return allStations
  }
}

extension AllStations {
  func citiesWithStations(includeEmpty: Bool = false) -> [CityModel] {
    (countries ?? [])
      .flatMap { $0.regions ?? [] }
      .flatMap { $0.settlements ?? [] }
      .compactMap { settlement -> CityModel? in
        guard
          let cityTitle = settlement.title, !cityTitle.isEmpty,
          let cityId = settlement.codes?.yandex_code
            else { return nil }
        
        let stations = (settlement.stations ?? []).compactMap { station -> StationModel? in
          guard
            let stationTitle = station.title, !stationTitle.isEmpty,
            let stationId = station.codes?.yandex_code ?? station.code
              else { return nil }
          
          return StationModel(
            id: stationId,
            title: stationTitle,
            transportType: station.transport_type,
            cityId: cityId,
            cityTitle: cityTitle
          )
        }
        
        guard includeEmpty || !stations.isEmpty else { return nil }
        return CityModel(id: cityId, title: cityTitle, stations: stations)
      }
  }
}
