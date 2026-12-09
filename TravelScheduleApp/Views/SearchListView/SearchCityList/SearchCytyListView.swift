//
//  SearchCityListView.swift
//  TravelScheduleApp
//
//  Created by Данил on 27/11/2026.
//

import SwiftUI

struct SearchCityListView: View {
  @ObservedObject private var viewModel: SearchCityListViewModel
  @Environment(\.dismiss) private var dismiss
  
  init(delegate: SearchListViewModelDelegate?, option: SeatchCityOption) {
    self.viewModel = SearchCityListViewModel(delegate: delegate,
                                             option: option,
                                             service: MockAllStationsService())
  }
  
  var body: some View {
    if let error = viewModel.error {
      error.view
    } else {
      NavigationStack {
        List {
          ForEach(viewModel.cityTitles, id: \.self) { title in
            NavigationLink {
              SearchStationListView(delegate: viewModel.delegate,
                                    option: viewModel.option,
                                    stations: viewModel.didTapRow(cityTitle: title))
            } label: {
              ItemRow(title: title)
            }
            .navigationLinkIndicatorVisibility(.hidden)
            .listRowInsets(EdgeInsets())
            .listRowSeparator(.hidden)
            .listRowBackground(Color.whiteYP)
          }
        }
        .listStyle(.plain)
        .navigationTitle("Выбор города")
        .navigationBarTitleDisplayMode(.inline)
        .scrollContentBackground(.hidden)
        .background(.whiteYP)
        .searchable(text: $viewModel.searchText, placement: .navigationBarDrawer(displayMode: .always),prompt: "Введите запрос")
        .toolbar {
          ToolbarItem(placement: .topBarLeading) {
            Button {
              dismiss()
            } label: {
              Image(systemName: "chevron.left")
                .fontWeight(.semibold)
                .foregroundStyle(Color.blackYP)
            }
          }
        }
        .overlay {
          if viewModel.cityTitles.isEmpty && !viewModel.searchText.isEmpty {
            Text("Город не найден")
              .font(.system(size: 24, weight: .bold))
              .foregroundStyle(.blackYP)
          }
        }
      }
      .tint(.blackYP)
    }
  }
}
