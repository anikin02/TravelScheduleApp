//
//  Mocks.swift
//  TravelScheduleApp
//
//  Created by Данил on 28/11/2026.
//

import Foundation

enum MockData {
  static let rzdLogo = ""            // TODO: ссылка на логотип РЖД
  static let fgkLogo = ""            // TODO: ссылка на логотип ФГК
  static let uralLogisticsLogo = ""  // TODO: ссылка на логотип Урал логистики

  static let email = "i.lozgkina@yandex.ru"
  static let phone = "+7 (904) 329-27-71"

  static func date(_ day: Int, _ month: Int = 1, _ hour: Int, _ minute: Int) -> Date {
    var calendar = Calendar(identifier: .gregorian)
    calendar.timeZone = TimeZone(identifier: "Europe/Moscow")!
    return calendar.date(from: DateComponents(
      year: 2027, month: month, day: day, hour: hour, minute: minute
    ))!
  }

  static let rzd = Components.Schemas.Carrier(
    code: 1,
    title: "РЖД",
    phone: phone,
    logo: rzdLogo,
    email: email,
    codes: .init(icao: "RZD", sirena: "РЖД", iata: "RZ")
  )

  static let fgk = Components.Schemas.Carrier(
    code: 2,
    title: "ФГК",
    phone: phone,
    logo: fgkLogo,
    email: email,
    codes: .init(icao: "FGK", sirena: "ФГК", iata: "FG")
  )

  static let uralLogistics = Components.Schemas.Carrier(
    code: 3,
    title: "Урал логистика",
    phone: phone,
    logo: uralLogisticsLogo,
    email: email,
    codes: .init(icao: "URL", sirena: "УЛ", iata: "UL")
  )

  static let rzdFull = Components.Schemas.Carrier(
    code: 1,
    title: "ОАО «РЖД»",
    phone: phone,
    logo: rzdLogo,
    email: email
  )

  static let fgkFull = Components.Schemas.Carrier(
    code: 2,
    title: "АО «ФГК»",
    phone: phone,
    logo: fgkLogo,
    email: email
  )

  static let uralLogisticsFull = Components.Schemas.Carrier(
    code: 3,
    title: "ООО «Урал логистика»",
    phone: phone,
    logo: uralLogisticsLogo,
    email: email
  )

  static let moscowStation = Components.Schemas.Station(
    _type: "station",
    title: "Москва (Ярославский вокзал)",
    short_title: "Ярославский вокзал",
    popular_title: "Ярославский вокзал",
    code: "s2006004",
    lat: 55.7766,
    lng: 37.6554,
    station_type: "train_station",
    station_type_name: "вокзал",
    transport_type: "train",
    distance: 0.5,
    majority: 1,
    direction: "Ярославское",
    codes: .init(yandex_code: "s2006004", esr_code: "195506"),
    type_choices: .init(
      desktop_url: "https://rasp.yandex.ru/station/s2006004",
      touch_url: "https://t.rasp.yandex.ru/station/s2006004"
    )
  )

  static let spbStation = Components.Schemas.Station(
    _type: "station",
    title: "Санкт-Петербург (Московский вокзал)",
    short_title: "Московский вокзал",
    popular_title: "Московский вокзал",
    code: "s9602494",
    lat: 59.9306,
    lng: 30.3622,
    station_type: "train_station",
    station_type_name: "вокзал",
    transport_type: "train",
    distance: 1.2,
    majority: 1,
    direction: "Московское",
    codes: .init(yandex_code: "s9602494", esr_code: "031801"),
    type_choices: .init(
      desktop_url: "https://rasp.yandex.ru/station/s9602494",
      touch_url: "https://t.rasp.yandex.ru/station/s9602494"
    )
  )

  static let kostromaStation = Components.Schemas.Station(
    _type: "station",
    title: "Кострома (Кострома-Новая)",
    short_title: "Кострома-Новая",
    popular_title: "Кострома-Новая",
    code: "s9610530",
    lat: 57.7678,
    lng: 40.9269,
    station_type: "train_station",
    station_type_name: "вокзал",
    transport_type: "train",
    distance: 2.4,
    majority: 2,
    direction: "Ярославское",
    codes: .init(yandex_code: "s9610530", esr_code: "309007"),
    type_choices: .init(
      desktop_url: "https://rasp.yandex.ru/station/s9610530",
      touch_url: "https://t.rasp.yandex.ru/station/s9610530"
    )
  )

  static func thread(
    uid: String,
    title: String,
    number: String,
    carrier: Components.Schemas.Carrier,
    startTime: String
  ) -> Components.Schemas.Thread {
    .init(
      uid: uid,
      title: title,
      number: number,
      carrier: carrier,
      transport_type: "train",
      vehicle: "Поезд",
      start_time: startTime,
      days: "ежедневно"
    )
  }

  static let rzdThread = thread(
    uid: "mock_thread_rzd", title: "Москва — Санкт-Петербург",
    number: "001А", carrier: rzd, startTime: "22:30"
  )
  static let fgkThread = thread(
    uid: "mock_thread_fgk", title: "Москва — Санкт-Петербург",
    number: "002Б", carrier: fgk, startTime: "01:15"
  )
  static let uralThread = thread(
    uid: "mock_thread_ural", title: "Москва — Санкт-Петербург",
    number: "003В", carrier: uralLogistics, startTime: "12:30"
  )

  static func segment(
    thread: Components.Schemas.Thread,
    departure: Date,
    arrival: Date,
    hours: Int
  ) -> Components.Schemas.Segment {
    .init(
      from: moscowStation,
      to: spbStation,
      departure: departure,
      arrival: arrival,
      thread: thread,
      tickets_info: .init(
        et_marker: true,
        places: [
          .init(name: "Плацкарт", price: .init(currency: "RUB", whole: 1990, cents: 0)),
          .init(name: "Купе", price: .init(currency: "RUB", whole: 3490, cents: 0))
        ]
      ),
      duration: hours * 3600
    )
  }

  static let segments: [Components.Schemas.Segment] = [
    segment(thread: rzdThread,
            departure: date(14, 1, 22, 30), arrival: date(15, 1, 8, 15), hours: 20),
    segment(thread: fgkThread,
            departure: date(15, 1, 1, 15), arrival: date(15, 1, 9, 0), hours: 9),
    segment(thread: uralThread,
            departure: date(16, 1, 12, 30), arrival: date(16, 1, 21, 0), hours: 9),
    segment(thread: rzdThread,
            departure: date(17, 1, 22, 30), arrival: date(18, 1, 8, 15), hours: 20),
    segment(thread: fgkThread,
            departure: date(18, 1, 1, 15), arrival: date(18, 1, 9, 0), hours: 9),
    segment(thread: uralThread,
            departure: date(19, 1, 12, 30), arrival: date(19, 1, 21, 0), hours: 9)
  ]
}

final class MockAllStationsService: AllStationsServiceProtocol {
  func getAllStations() async throws -> AllStations {
    AllStations(countries: [
      .init(
        title: "Россия",
        codes: .init(yandex_code: "l225"),
        regions: [
          .init(
            title: "Москва и Московская область",
            codes: .init(yandex_code: "r213"),
            settlements: [
              .init(
                title: "Москва",
                codes: .init(yandex_code: "c213"),
                stations: [MockData.moscowStation]
              )
            ]
          ),
          .init(
            title: "Санкт-Петербург и Ленинградская область",
            codes: .init(yandex_code: "r10174"),
            settlements: [
              .init(
                title: "Санкт-Петербург",
                codes: .init(yandex_code: "c2"),
                stations: [MockData.spbStation]
              )
            ]
          ),
          .init(
            title: "Костромская область",
            codes: .init(yandex_code: "r7"),
            settlements: [
              .init(
                title: "Кострома",
                codes: .init(yandex_code: "c7"),
                stations: [MockData.kostromaStation]
              )
            ]
          )
        ]
      )
    ])
  }
}

final class MockCarrierInfoService: CarrierInfoServiceProtocol {
  func getCarrierInfo(code: String, system: String?) async throws -> CarrierInfo {
    let carrier: Components.Schemas.Carrier = switch code {
    case "2": MockData.fgkFull
    case "3": MockData.uralLogisticsFull
    default: MockData.rzdFull
    }
    return CarrierInfo(carrier: carrier)
  }
}

final class MockCopyrightService: CopyrightServiceProtocol {
  func getCopyright(format: String?) async throws -> Copyright {
    Copyright(copyright: .init(
      logo_vm: "", // TODO: ссылка на баннер (вертикальный монохромный)
      url: "http://rasp.yandex.ru/",
      logo_vd: "", // TODO: ссылка на баннер (вертикальный чёрно-белый)
      logo_hy: "", // TODO: ссылка на баннер (горизонтальный цветной)
      logo_hd: "", // TODO: ссылка на баннер (горизонтальный чёрно-белый)
      logo_vy: "", // TODO: ссылка на баннер (вертикальный цветной)
      text: "Данные предоставлены сервисом Яндекс Расписания",
      logo_hm: "" // TODO: ссылка на баннер (горизонтальный монохромный)
    ))
  }
}

final class MockNearestCityService: NearestCityServiceProtocol {
  func getNearestCity(lat: Double, lng: Double, distance: Int?) async throws -> NearestCity {
    NearestCity(
      distance: 0.8,
      code: "c213",
      title: "Москва",
      popular_title: "Москва",
      short_title: "Москва",
      lat: 55.7558,
      lng: 37.6173,
      _type: "settlement"
    )
  }
}

final class MockNearestStationsService: NearestStationsServiceProtocol {
  func getNearestStations(lat: Double, lng: Double, distance: Int) async throws -> NearestStations {
    let stations = [MockData.moscowStation, MockData.kostromaStation, MockData.spbStation]
    return NearestStations(
      pagination: .init(total: stations.count, limit: 100, offset: 0),
      stations: stations
    )
  }
}

final class MockRouteStationsService: RouteStationsServiceProtocol {
  func getRouteStations(uid: String, date: String?) async throws -> RouteStations {
    RouteStations(
      title: "Москва — Санкт-Петербург",
      uid: uid,
      from: MockData.moscowStation,
      to: MockData.spbStation,
      transport_type: "train",
      vehicle: "Поезд",
      days: "ежедневно",
      stops: [
        .init(
          arrival: "",
          departure: "2027-01-14T22:30:00+03:00",
          stop_time: 0,
          duration: 0,
          terminal: "",
          platform: "1",
          station: MockData.moscowStation
        ),
        .init(
          arrival: "2027-01-15T04:10:00+03:00",
          departure: "2027-01-15T04:25:00+03:00",
          stop_time: 900,
          duration: 20_700,
          terminal: "",
          platform: "2",
          station: MockData.kostromaStation
        ),
        .init(
          arrival: "2027-01-15T08:15:00+03:00",
          departure: "",
          stop_time: 0,
          duration: 38_700,
          terminal: "",
          platform: "5",
          station: MockData.spbStation
        )
      ],
      interval: nil
    )
  }
}

final class MockScheduleBetweenStationsService: ScheduleBetweenStationsServiceProtocol {
  func getSchedule(
    from: String,
    to: String,
    date: String?,
    transportTypes: String?,
    transfers: Bool?
  ) async throws -> ScheduleBetweenStations {
    ScheduleBetweenStations(
      pagination: .init(total: MockData.segments.count, limit: 100, offset: 0),
      segments: MockData.segments,
      interval_segments: []
    )
  }
}

final class MockStationScheduleService: StationScheduleServiceProtocol {
  func getStationSchedule(
    station: String,
    date: String?,
    transportTypes: String?
  ) async throws -> StationSchedule {
    StationSchedule(
      date: "2027-01-14",
      pagination: .init(total: 3, limit: 100, offset: 0),
      station: MockData.moscowStation,
      schedule: [
        .init(
          except_days: "",
          arrival: MockData.date(15, 1, 8, 15),
          departure: MockData.date(14, 1, 22, 30),
          thread: MockData.rzdThread,
          days: "ежедневно",
          stops: "Кострома-Новая, Бологое",
          terminal: "",
          platform: "1"
        ),
        .init(
          except_days: "",
          arrival: MockData.date(15, 1, 9, 0),
          departure: MockData.date(15, 1, 1, 15),
          thread: MockData.fgkThread,
          days: "ежедневно",
          stops: "Тверь, Бологое",
          terminal: "",
          platform: "2"
        ),
        .init(
          except_days: "",
          arrival: MockData.date(16, 1, 21, 0),
          departure: MockData.date(16, 1, 12, 30),
          thread: MockData.uralThread,
          days: "по будням",
          stops: "Тверь",
          terminal: "",
          platform: "3"
        )
      ],
      interval_schedule: [
        .init(
          except_days: "",
          thread: MockData.rzdThread,
          interval: .init(
            density: "поезд раз в 30 минут",
            begin_time: MockData.date(14, 1, 6, 0),
            end_time: MockData.date(14, 1, 23, 0)
          )
        )
      ],
      directions: [
        .init(code: "all", title: "все направления"),
        .init(code: "spb", title: "на Санкт-Петербург")
      ],
      schedule_direction: .init(code: "all", title: "все направления")
    )
  }
}
