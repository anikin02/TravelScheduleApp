//
//  SearchRouteList.swift
//  TravelScheduleApp
//
//  Created by Данил on 01/12/2026.
//

import SwiftUI

struct SearchRouteListView: View {
  @ObservedObject var viewModel: SearchRouteListViewModel
  @Environment(\.dismiss) private var dismiss
  
  init(viewModel: SearchRouteListViewModel) {
    self.viewModel = viewModel
  }
  
  var body: some View {
    if let error = viewModel.error {
      error.view
    } else {
      NavigationStack {
        ZStack(alignment: .bottom) {
          VStack(alignment: .leading, spacing: 0) {
            Text(viewModel.titleText)
              .font(.system(size: 24, weight: .bold))
              .foregroundStyle(.blackYP)
              .padding(16)
            if viewModel.visibleRoutes.isEmpty {
              Text("Вариантов нет")
                .foregroundStyle(.blackYP)
                .font(.system(size: 24, weight: .bold))
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                .padding(.bottom, 92)
            } else {
              List {
                ForEach(viewModel.visibleRoutes, id: \.id) { route in
                  NavigationLink {
                    CarrierView(logoCarrierUrl: route.carrier?.logoURL, title: route.carrier?.title ?? "", email: route.carrier?.email ?? "", phoneNumber: route.carrier?.phoneNumber ?? "")
                  } label: {
                    RouteItemView(logoCarrierUrl: route.carrierLogoURL, carrierTitles: route.carrierTitle, timeFrom: route.departureTime, timeTo: route.arrivalTime, duration: route.durationText, transferCityTitle: route.transferText, dateText: route.dateText)
                  }
                  .navigationLinkIndicatorVisibility(.hidden)
                  .listRowSeparator(.hidden)
                  .listRowBackground(Color.clear)
                  .listRowInsets(EdgeInsets(top: 0, leading: 16, bottom: 8, trailing: 16))
                }
              }
              .listStyle(.plain)
              .scrollContentBackground(.hidden)
              .background(Color.clear)
              .contentMargins(.bottom, 92, for: .scrollContent)
            }
            
          }
          .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)
          
          NavigationLink {
            FilterView(filter: viewModel.filter ?? .init(), delegate: viewModel)
          } label: {
            HStack {
              Text("Уточнить время")
                .foregroundStyle(.fullWhiteYP)
                .font(.system(size: 17, weight: .bold))
              
              if viewModel.isFilter {
                Circle()
                  .fill(.redYP)
                  .frame(width: 8, height: 8)
              }
            }
            .padding(.vertical, 20)
            .frame(maxWidth: .infinity)
            .background(.blueYP)
            .clipShape(.rect(cornerRadius: 16))
          }
          .padding(.horizontal, 16)
          .padding(.bottom, 24)
        }
        .background(.whiteYP)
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
        .task { await viewModel.load() }
      }
      .tint(.blackYP)
    }
  }
}
