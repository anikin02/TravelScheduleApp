//
//  CarrierModel.swift
//  TravelScheduleApp
//
//  Created by Данил on 01/12/2026.
//

import Foundation

struct CarrierModel: Equatable  {
  let title: String
  let email: String
  let phoneNumber: String
  let logoURL: URL?
}

struct RouteCellModel: Identifiable, Equatable {
  let id: String
  let carrierTitle: String
  let carrierCode: Int?
  var carrier: CarrierModel?
  var carrierLogoURL: URL?
  let transferText: String?
  let dateText: String
  let departureTime: String
  let arrivalTime: String
  let durationText: String
  let departureDate: Date
  let departureHour: Int
}

extension RouteCellModel {
  init(segment: Components.Schemas.Segment) {
    let departure = segment.departure ?? .distantPast
    let arrival = segment.arrival ?? .distantPast

    let rideThreads = (segment.details ?? [])
      .filter { $0.is_transfer != true }
      .compactMap(\.thread)
    let threads = rideThreads.isEmpty ? [segment.thread].compactMap { $0 } : rideThreads
    let carriers = threads.compactMap(\.carrier)

    var seen = Set<String>()
    let titles = carriers
      .compactMap(\.title)
      .map { $0.components(separatedBy: "/").first ?? $0 }
      .filter { seen.insert($0).inserted }

    let seconds = segment.duration ?? max(0, Int(arrival.timeIntervalSince(departure)))
    let transferCities = (segment.transfers ?? []).compactMap(\.title)

    let uids = threads.compactMap(\.uid).joined(separator: "+")

    id = "\(uids)|\(Int(departure.timeIntervalSince1970))|\(Int(arrival.timeIntervalSince1970))"
    carrierTitle = titles.joined(separator: ", ")
    carrierCode = carriers.first?.code
    carrierLogoURL = Self.logoURL(carriers.first?.logo)
    transferText = Self.transferText(cities: transferCities)
    dateText = Self.dateFormatter.string(from: departure)
    departureTime = Self.timeFormatter.string(from: departure)
    arrivalTime = Self.timeFormatter.string(from: arrival)
    durationText = Self.durationText(seconds: seconds)
    departureDate = departure
    
    departureHour = Int(departureTime.prefix(2)) ?? 0
  }
}

private extension RouteCellModel {
  static let timeZone = TimeZone(identifier: "Europe/Moscow") ?? .current

  static let dateFormatter: DateFormatter = {
    let formatter = DateFormatter()
    formatter.locale = Locale(identifier: "ru_RU")
    formatter.timeZone = RouteCellModel.timeZone
    formatter.dateFormat = "d MMMM"
    return formatter
  }()

  static let timeFormatter: DateFormatter = {
    let formatter = DateFormatter()
    formatter.locale = Locale(identifier: "ru_RU")
    formatter.timeZone = RouteCellModel.timeZone
    formatter.dateFormat = "HH:mm"
    return formatter
  }()

  static func durationText(seconds: Int) -> String {
    let days = seconds / 86_400
    let hours = (seconds % 86_400) / 3_600
    if days > 0 { return "\(days) дн \(hours) ч" }
    if hours == 0 { return "\(seconds / 60) мин" }

    let word: String
    switch (hours % 100, hours % 10) {
    case (11...14, _): word = "часов"
    case (_, 1): word = "час"
    case (_, 2...4): word = "часа"
    default: word = "часов"
    }
    return "\(hours) \(word)"
  }

  static func transferText(cities: [String]) -> String? {
    guard !cities.isEmpty else { return nil }
    let prefix = cities.count > 1 ? "С пересадками: " : "С пересадкой: "
    return prefix + cities.joined(separator: ", ")
  }

  static func logoURL(_ string: String?) -> URL? {
    guard let string, !string.isEmpty else { return nil }
    let normalized = string.hasPrefix("//") ? "https:" + string : string
    return normalized.hasPrefix("http") ? URL(string: normalized) : nil
  }
}
