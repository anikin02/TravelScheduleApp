//
//  StationModel.swift
//  TravelScheduleApp
//
//  Created by Данил on 28/11/2026.
//

struct StationModel: Identifiable, Hashable {
  let id: String
  let title: String
  let transportType: String?
  let cityId: String
  let cityTitle: String
}
