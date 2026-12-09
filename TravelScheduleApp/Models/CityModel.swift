//
//  CityModel.swift
//  TravelScheduleApp
//
//  Created by Данил on 28/11/2026.
//

struct CityModel: Identifiable, Hashable {
  let id: String
  let title: String
  let stations: [StationModel]
}
