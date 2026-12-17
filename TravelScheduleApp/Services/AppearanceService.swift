//
//  AppearanceService.swift
//  TravelScheduleApp
//
//  Created by Данил on 12/12/2026.
//

import SwiftUI
import Combine

enum AppTheme: String, CaseIterable {
  case light
  case dark
  
  var colorScheme: ColorScheme {
    switch self {
      case .light: .light
      case .dark: .dark
    }
  }
}

final class AppearanceService: ObservableObject {
  static let shared = AppearanceService()
  
  private let key = "selectedTheme"
  private let defaults: UserDefaults = .standard
  
  @Published var currentTheme: AppTheme {
    didSet {
      defaults.set(currentTheme.rawValue, forKey: key)
    }
  }
  
  private init() {
    let rawValue = defaults.string(forKey: key) ?? ""
    self.currentTheme = AppTheme(rawValue: rawValue) ?? .light
  }
}
