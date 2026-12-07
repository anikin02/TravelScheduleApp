//
//  RoutesFilter.swift
//  TravelScheduleApp
//
//  Created by Данил on 05/12/2026.
//

import Foundation

enum DepartureTime: String, CaseIterable, Identifiable {
  case morning, day, evening, night
  
  var id: String { rawValue }
  
  var title: String {
    switch self {
      case .morning: "Утро 06:00 - 12:00"
      case .day:     "День 12:00 - 18:00"
      case .evening: "Вечер 18:00 - 00:00"
      case .night:   "Ночь 00:00 - 06:00"
    }
  }
  
  var hours: Range<Int> {
    switch self {
      case .morning: 6..<12
      case .day:     12..<18
      case .evening: 18..<24
      case .night:   0..<6
    }
  }
  
  func contains(hour: Int) -> Bool {
    hours.contains(hour)
  }
}

enum TransfersOption: String, CaseIterable, Identifiable {
  case yes, no
  
  var id: String { rawValue }
  
  var title: String {
    switch self {
      case .yes: "Да"
      case .no:  "Нет"
    }
  }
}

struct RoutesFilter: Equatable {
  var departureTimes: Set<DepartureTime> = []
  var transfers: TransfersOption? = nil
  
  var isActive: Bool { !departureTimes.isEmpty || transfers != nil }
}
