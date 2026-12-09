//
//  SearchListViewModelDelegate.swift
//  TravelScheduleApp
//
//  Created by Данил on 30/11/2026.
//

protocol SearchListViewModelDelegate: AnyObject {
  func didStationSelected(station: StationModel, option: SeatchCityOption)
}
