//
//  MainView.swift
//  TravelScheduleApp
//
//  Created by Данил on 27/11/2026.
//

import SwiftUI

struct MainView: View {
  @StateObject private var viewModel: MainViewModel = .init()
  
  var body: some View {
    Group {
      if let error = viewModel.error {
        error.view
      } else {
        VStack(spacing: 16) {
          ScrollView(.horizontal, showsIndicators: false) {
            LazyHStack(spacing: 12) {
              ForEach(viewModel.stories) { story in
                StoryCardView(model: story)
                  .overlay {
                    RoundedRectangle(cornerRadius: 10)
                      .strokeBorder(.blueYP, lineWidth: 4)
                      .allowsHitTesting(false)
                      .opacity(viewModel.isWatchedStory(story) ? 0 : 1)
                  }
                  .opacity(viewModel.isWatchedStory(story) ? 0.5 : 1)
                  .onTapGesture {
                    viewModel.currentStory = story
                    viewModel.isStoryPresented = true
                  }
              }
            }
            .padding(.horizontal, 16)
          }
          .fixedSize(horizontal: false, vertical: true)
          .fullScreenCover(isPresented: $viewModel.isStoryPresented) {
            StoryView(
              currentStoryIndex: viewModel.currentStoryIndex(),
              stories: viewModel.stories,
              delegate: viewModel
            )
          }
          
          HStack {
            VStack(alignment: .leading) {
              CitySelectedButton(text: viewModel.fromText, placeholder: "Откуда") {
                viewModel.openSearch(.from)
              }
              CitySelectedButton(text: viewModel.toText, placeholder: "Куда") {
                viewModel.openSearch(.to)
              }
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(.fullWhiteYP)
            .clipShape(RoundedRectangle(cornerRadius: 20))
            .padding(16)
            .fullScreenCover(item: $viewModel.searchOption) { option in
              SearchCityListView(delegate: viewModel, option: option)
            }
            
            Button {
              viewModel.swap()
            } label: {
              Image(.change)
                .resizable()
                .frame(width: 24, height: 24)
                .padding(6)
            }
            .background(.fullWhiteYP)
            .clipShape(.circle)
            .padding(.horizontal, 16)
          }
          .background(.blueYP)
          .clipShape(RoundedRectangle(cornerRadius: 24))
          .padding(.horizontal, 16)
          .padding(.top, 20)
          
          if viewModel.showButtonSearch() {
            Button {
              viewModel.didTappedButtonSearch()
            } label: {
              Text("Найти")
                .font(.system(size: 17, weight: .bold))
                .foregroundStyle(.fullWhiteYP)
                .padding(.vertical, 20)
                .padding(.horizontal, 47.5)
                .background(.blueYP)
                .clipShape(RoundedRectangle(cornerRadius: 16))
            }
            .fullScreenCover(isPresented: $viewModel.isSearchRoutes, onDismiss: {
              viewModel.closeSearchRoutesView()
            }) {
              if let from = viewModel.stationFromSelected,
                 let to = viewModel.stationToSelected {
                SearchRouteListView(
                  viewModel: SearchRouteListViewModel(
                    from: from,
                    to: to,
                    scheduleService: MockScheduleBetweenStationsService(),
                    carrierService: MockCarrierInfoService()
                  )
                )
              }
            }
          }
          
          Spacer()
        }
      }
    }
    .background(.whiteYP)
  }
}
