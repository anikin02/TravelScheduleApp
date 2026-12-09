//
//  SearchStationListView.swift
//  TravelScheduleApp
//
//  Created by Данил on 30/11/2026.
//

import SwiftUI

struct SearchStationListView: View {
  @ObservedObject private var viewModel: SearchStationListViewModel
  
  init(delegate: SearchListViewModelDelegate?, option: SeatchCityOption, stations: [StationModel]) {
    self.viewModel = SearchStationListViewModel(delegate: delegate,
                                                option: option,
                                                stations: stations)
  }
  
  var body: some View {
    if let error = viewModel.error {
      error.view
    } else {
      List {
        ForEach(viewModel.stationTitles, id: \.self) { title in
          Button {
            viewModel.didTapRow(stationTitle: title)
          } label: {
            ItemRow(title: viewModel.makeTitleString(from: title))
          }
          .listRowInsets(EdgeInsets())
          .listRowSeparator(.hidden)
          .listRowBackground(Color.whiteYP)
        }
      }
      .listStyle(.plain)
      .scrollContentBackground(.hidden)
      .background(.whiteYP)
      .navigationTitle("Выбор станиции")
      .navigationBarTitleDisplayMode(.inline)
      .background(.whiteYP)
      .searchable(text: $viewModel.searchText, placement:
          .navigationBarDrawer(displayMode: .always),prompt: "Введите запрос")
      .overlay {
        if viewModel.stationTitles.isEmpty && !viewModel.searchText.isEmpty {
          Text("Станция не найдена")
            .font(.system(size: 24, weight: .bold))
            .foregroundStyle(.blackYP)
        }
      }
    }
  }
}
