//
//  MainViewModel.swift
//  TravelScheduleApp
//
//  Created by Данил on 28/11/2026.
//

import Combine

final class MainViewModel: ObservableObject {
  @Published private(set) var stationFromSelected: StationModel?
  @Published private(set) var stationToSelected: StationModel?
  @Published private var watchedStoryIds: Set<Int> = []
  @Published var searchOption: SeatchCityOption?
  @Published var isSearchRoutes: Bool = false
  @Published var error: ErrorState? = nil // В дальнейшем будет зависить от работы с сетью, а пока нужно вручную указать тип ошибки
  @Published var currentStory: StoryModel?
  @Published var isStoryPresented = false
  private let watchedStoriesService: WatchedStoriesService = .shared
  private(set) var stories: [StoryModel] = StoryModel.stories
  var fromText: String { stationFromSelected?.title ?? "" }
  var toText: String { stationToSelected?.title ?? "" }
  
  init() {
    watchedStoryIds = watchedStoriesService.watchedStoryIds
  }
  
  func swap() {
    (stationFromSelected, stationToSelected) = (stationToSelected, stationFromSelected)
  }
  
  func showButtonSearch() -> Bool {
    fromText != "" && toText != ""
  }
  
  func openSearch(_ option: SeatchCityOption) {
    searchOption = option
  }
  
  func didTappedButtonSearch() {
    isSearchRoutes = true
  }
  
  func closeSearchRoutesView() {
    isSearchRoutes = false
  }
  
  func isWatchedStory(_ story: StoryModel) -> Bool {
    watchedStoriesService.isWatched(story.id)
  }
  
  func currentStoryIndex() -> Int {
    guard let currentStory else { return 0 }
    return stories.firstIndex(of: currentStory) ?? 0
  }
  
  private func selectFrom(_ station: StationModel) {
    stationFromSelected = station
  }
  
  private func selectTo(_ station: StationModel) {
    stationToSelected = station
  }
}

extension MainViewModel: SearchListViewModelDelegate {
  func didStationSelected(station: StationModel, option: SeatchCityOption) {
    switch option {
      case .from: selectFrom(station)
      case .to: selectTo(station)
    }
    
    searchOption = nil
  }
}

extension MainViewModel: StoryDelegate {
  func watchStory(storyIndex: Int) {
    guard stories.indices.contains(storyIndex) else { return }
    
    let storyId = stories[storyIndex].id
    
    watchedStoriesService.markAsWatched(storyId)
    watchedStoryIds.insert(storyId)
  }
}
