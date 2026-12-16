//
//  Mocks.swift
//  TravelScheduleApp
//
//  Created by Данил on 28/11/2026.
//

import Foundation

enum MockData {

  static let rzdLogo = "https://yastat.net/s3/rasp/media/data/company/logo/logo.gif"
  static let dossLogo = "https://yastat.net/s3/rasp/media/data/company/logo/doss.jpg"
  static let fgkLogo = "https://yastat.net/s3/rasp/media/data/company/logo/doss.jpg"
  static let uralLogisticsLogo = "https://yastat.net/s3/rasp/media/data/company/logo/doss.jpg"

  static let email = "i.lozgkina@yandex.ru"
  static let phone = "+7 (904) 329-27-71"

  static func date(_ day: Int, _ month: Int = 1, _ hour: Int, _ minute: Int) -> Date {
    var calendar = Calendar(identifier: .gregorian)
    calendar.timeZone = TimeZone(identifier: "Europe/Moscow") ?? .current
    return calendar.date(from: DateComponents(
      year: 2027, month: month, day: day, hour: hour, minute: minute
    ))!
  }

  static func iso(_ string: String) -> Date {
    ISO8601DateFormatter().date(from: string) ?? Date()
  }

  static let rzd = Components.Schemas.Carrier(
    code: 112,
    title: "РЖД",
    phone: phone,
    logo: rzdLogo,
    email: email,
    codes: .init(icao: "RZD", sirena: "РЖД", iata: "RZ")
  )

  static let doss = Components.Schemas.Carrier(
    code: 4240,
    title: "РЖД/ДОСС",
    phone: phone,
    logo: dossLogo,
    email: email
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
    code: 112,
    title: "ОАО «РЖД»",
    phone: phone,
    logo: rzdLogo,
    email: email
  )

  static let dossFull = Components.Schemas.Carrier(
    code: 4240,
    title: "РЖД/ДОСС",
    phone: phone,
    logo: dossLogo,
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
    code: "s2000002",
    lat: 55.7766,
    lng: 37.6554,
    station_type: "train_station",
    station_type_name: "вокзал",
    transport_type: "train",
    distance: 0.5,
    majority: 1,
    direction: "Ярославское",
    codes: .init(yandex_code: "s2000002", esr_code: "195506"),
    type_choices: .init(
      desktop_url: "https://rasp.yandex.ru/station/s2000002",
      touch_url: "https://t.rasp.yandex.ru/station/s2000002"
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

  static let vladivostokStation = Components.Schemas.Station(
    _type: "station",
    title: "Владивосток",
    code: "s9608404",
    station_type: "station",
    station_type_name: "станция",
    transport_type: "train",
    codes: .init(yandex_code: "s9608404")
  )

  static func city(_ code: String, _ title: String) -> Components.Schemas.Station {
    .init(_type: "settlement", title: title, short_title: title, popular_title: title, code: code)
  }

  static func trainStation(_ code: String, _ title: String) -> Components.Schemas.Station {
    .init(
      _type: "station",
      title: title,
      code: code,
      station_type: "train_station",
      station_type_name: "вокзал",
      transport_type: "train",
      codes: .init(yandex_code: code)
    )
  }

  static let moscowCity = city("c213", "Москва")
  static let spbCity = city("c2", "Санкт-Петербург")
  static let kostromaCity = city("c7", "Кострома")
  static let kovrovCity = city("c10664", "Ковров")
  static let vladivostokCity = city("c75", "Владивосток")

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
  static let rzdKostromaThread = thread(
    uid: "mock_thread_rzd_kostroma", title: "Кострома — Санкт-Петербург",
    number: "005А", carrier: rzd, startTime: "04:25"
  )
  static let fgkThread = thread(
    uid: "mock_thread_fgk", title: "Москва — Санкт-Петербург",
    number: "002Б", carrier: fgk, startTime: "01:15"
  )
  static let uralThread = thread(
    uid: "mock_thread_ural", title: "Москва — Санкт-Петербург",
    number: "003В", carrier: uralLogistics, startTime: "12:30"
  )

  static let vdkMoscow001Thread = thread(
    uid: "001YE_9_2", title: "Владивосток — Москва",
    number: "001Э", carrier: rzd, startTime: "22:25"
  )
  static let vdkMoscow009Thread = thread(
    uid: "009N_12_2", title: "Владивосток — Москва",
    number: "009Н", carrier: rzd, startTime: "13:45"
  )
  static let moscowSpb768Thread = thread(
    uid: "768A_0_2", title: "Москва — Санкт-Петербург",
    number: "768А", carrier: doss, startTime: "13:30"
  )
  static let samaraSpb063Thread = thread(
    uid: "063J_3_2", title: "Самара — Санкт-Петербург",
    number: "063Й", carrier: rzd, startTime: "12:19"
  )
  
  static func ride(
    thread: Components.Schemas.Thread,
    from: Components.Schemas.Station,
    to: Components.Schemas.Station,
    departure: Date,
    arrival: Date,
    duration: Int? = nil
  ) -> Components.Schemas.SegmentDetail {
    .init(
      from: from,
      to: to,
      departure: departure,
      arrival: arrival,
      duration: duration ?? Int(arrival.timeIntervalSince(departure)),
      thread: thread
    )
  }

  static func transferStop(
    point: Components.Schemas.Station,
    from: Components.Schemas.Station,
    to: Components.Schemas.Station,
    duration: Int
  ) -> Components.Schemas.SegmentDetail {
    .init(
      is_transfer: true,
      transfer_point: point,
      transfer_from: from,
      transfer_to: to,
      duration: duration
    )
  }

  static let ticketsInfo = Components.Schemas.TicketsInfo(
    et_marker: true,
    places: [
      .init(name: "Плацкарт", price: .init(currency: "RUB", whole: 1990, cents: 0)),
      .init(name: "Купе", price: .init(currency: "RUB", whole: 3490, cents: 0))
    ]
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
      tickets_info: ticketsInfo,
      duration: hours * 3600,
      has_transfers: false
    )
  }

  static func segmentViaKostroma(
    departure: Date,
    arrival: Date,
    hours: Int
  ) -> Components.Schemas.Segment {
    let toKostroma: TimeInterval = 20_400   // 5 ч 40 мин
    let transfer: TimeInterval = 900        // пересадка 15 мин
    let kostromaArrival = departure.addingTimeInterval(toKostroma)
    let kostromaDeparture = kostromaArrival.addingTimeInterval(transfer)

    return .init(
      departure: departure,
      arrival: arrival,
      tickets_info: ticketsInfo,
      duration: hours * 3600,
      has_transfers: true,
      transport_types: ["train", "train"],
      departure_from: moscowStation,
      arrival_to: spbStation,
      transfers: [kostromaCity],
      details: [
        ride(thread: rzdThread, from: moscowCity, to: kostromaCity,
             departure: departure, arrival: kostromaArrival),
        transferStop(point: kostromaCity, from: kostromaStation, to: kostromaStation,
                     duration: Int(transfer)),
        ride(thread: rzdKostromaThread, from: kostromaCity, to: spbCity,
             departure: kostromaDeparture, arrival: arrival)
      ]
    )
  }

  static let segments: [Components.Schemas.Segment] = [
    segmentViaKostroma(departure: date(14, 1, 22, 30), arrival: date(15, 1, 8, 15), hours: 20),
    segment(thread: fgkThread,
            departure: date(15, 1, 1, 15), arrival: date(15, 1, 9, 0), hours: 9),
    segment(thread: uralThread,
            departure: date(16, 1, 12, 30), arrival: date(16, 1, 21, 0), hours: 9),
    segmentViaKostroma(departure: date(17, 1, 22, 30), arrival: date(18, 1, 8, 15), hours: 20),
    segment(thread: fgkThread,
            departure: date(18, 1, 1, 15), arrival: date(18, 1, 9, 0), hours: 9),
    segment(thread: uralThread,
            departure: date(19, 1, 12, 30), arrival: date(19, 1, 21, 0), hours: 9),
    segment(thread: moscowSpb768Thread,
            departure: date(19, 1, 12, 30), arrival: date(19, 1, 21, 0), hours: 9)
  ]

  static let vladivostokCodes: Set<String> = ["c75", "s9608404"]
  static let spbCodes: Set<String> = ["c2", "s9602494"]

  static let vladivostokViaKovrov = Components.Schemas.Segment(
    departure: iso("2026-12-05T13:45:00+10:00"),
    arrival: iso("2026-12-11T21:55:00+03:00"),
    has_transfers: true,
    transport_types: ["train", "train"],
    departure_from: vladivostokStation,
    arrival_to: spbStation,
    transfers: [kovrovCity],
    details: [
      ride(thread: vdkMoscow009Thread, from: vladivostokCity, to: kovrovCity,
           departure: iso("2026-12-05T13:45:00+10:00"),
           arrival: iso("2026-12-11T11:43:00+03:00"), duration: 536_280),
      transferStop(point: kovrovCity,
                   from: trainStation("s9612156", "Ковров-1"),
                   to: trainStation("s9612156", "Ковров-1"),
                   duration: 2_160),
      ride(thread: samaraSpb063Thread, from: kovrovCity, to: spbCity,
           departure: iso("2026-12-11T12:19:00+03:00"),
           arrival: iso("2026-12-11T21:55:00+03:00"), duration: 34_560)
    ]
  )

  static let vladivostokViaMoscow = Components.Schemas.Segment(
    departure: iso("2026-12-05T22:25:00+10:00"),
    arrival: iso("2026-12-12T17:30:00+03:00"),
    has_transfers: true,
    transport_types: ["train", "train"],
    departure_from: vladivostokStation,
    arrival_to: spbStation,
    transfers: [moscowCity],
    details: [
      ride(thread: vdkMoscow001Thread, from: vladivostokCity, to: moscowCity,
           departure: iso("2026-12-05T22:25:00+10:00"),
           arrival: iso("2026-12-12T11:10:00+03:00"), duration: 589_500),
      transferStop(point: moscowCity,
                   from: trainStation("s2000002", "Москва (Ярославский вокзал)"),
                   to: trainStation("s2006004", "Москва (Ленинградский вокзал)"),
                   duration: 8_400),
      ride(thread: moscowSpb768Thread, from: moscowCity, to: spbCity,
           departure: iso("2026-12-12T13:30:00+03:00"),
           arrival: iso("2026-12-12T17:30:00+03:00"), duration: 14_400)
    ]
  )

  static let vladivostokSegments: [Components.Schemas.Segment] = [
    vladivostokViaKovrov,
    vladivostokViaMoscow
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
            title: "Приморский край",
            settlements: [
              .init(
                title: "Владивосток",
                codes: .init(yandex_code: "c75"),
                stations: [MockData.vladivostokStation]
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
    case "4240": MockData.dossFull
    default: MockData.rzdFull
    }
    return CarrierInfo(carrier: carrier)
  }
}

final class MockCopyrightService: CopyrightServiceProtocol {
  func getCopyright(format: String?) async throws -> Copyright {
    Copyright(copyright: .init(
      logo_vm: "",
      url: "http://rasp.yandex.ru/",
      logo_vd: #"<iframe frameborder="0" style="overflow: hidden; border: 0; width: 240px; height: 130px;" src="//yandex.st/rasp/media/apicc/copyright_vert_dark.html"></iframe>"#,
      logo_hy: #"<iframe frameborder="0" style="overflow: hidden; border: 0; width: 740px; height: 51px;" src="//yandex.st/rasp/media/apicc/copyright_horiz_yellow.html"></iframe>"#,
      logo_hd: "",
      logo_vy: "",
      text: "Данные предоставлены сервисом Яндекс Расписания",
      logo_hm: #"<iframe frameborder="0" style="overflow: hidden; border: 0; width: 740px; height: 51px;" src="//yandex.st/rasp/media/apicc/copyright_horiz_mono.html"></iframe>"#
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
    let isVladivostokToSpb = MockData.vladivostokCodes.contains(from)
      && MockData.spbCodes.contains(to)
    let segments = isVladivostokToSpb ? MockData.vladivostokSegments : MockData.segments

    return ScheduleBetweenStations(
      pagination: .init(total: segments.count, limit: 100, offset: 0),
      segments: segments,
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

extension StoryModel {
  static let stories: [StoryModel] = [
    .init(id: 1, title: "Много слов много слов много слов много слов", bodyText: "Много слов много слов много слов много слов много слов много слов много слов Много слов много слов много слов", image: .story1),
    .init(id: 2, title: "Одно", bodyText: "Одно слово", image: .story2),
    .init(id: 3, title: "Обычное название", bodyText: "Что-то описано", image: .story3),
    .init(id: 4, title: "Толпа людей", bodyText: "Очень большая толпа нейро-людей", image: .story4),
    .init(id: 5, title: "Поезд", bodyText: "Внутри поезда", image: .story5),
    .init(id: 6, title: "Пустое описание", bodyText: "", image: .story6),
  ]
}
