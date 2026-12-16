//
//  SettingViewModel.swift
//  TravelScheduleApp
//
//  Created by Данил on 13/12/2026.
//

import Combine

final class SettingViewModel: ObservableObject {
  @Published var isDarkTheme: Bool = false {
    didSet {
      appearanceService.currentTheme = isDarkTheme ? .dark : .light
    }
  }
  @Published var showUserAgreement: Bool = false
  @Published var errorState: ErrorState?
  
  private let appearanceService: AppearanceService = AppearanceService.shared
  
  init() {
    self.isDarkTheme = appearanceService.currentTheme == .dark
  }
}
