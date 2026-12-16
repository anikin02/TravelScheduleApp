//
//  WatchedStoriesService.swift
//  TravelScheduleApp
//
//  Created by Данил on 16/12/2026.
//

import Foundation

final class WatchedStoriesService {
  static let shared = WatchedStoriesService()
  
  private let key = "watchedStoryIds"
  private let defaults: UserDefaults = .standard
  
  private init() {}
  
  private(set) var watchedStoryIds: Set<Int> {
    get {
      Set(defaults.array(forKey: key) as? [Int] ?? [])
    }
    set {
      defaults.set(Array(newValue), forKey: key)
    }
  }
  
  func markAsWatched(_ id: Int) {
    watchedStoryIds.insert(id)
  }
  
  func isWatched(_ id: Int) -> Bool {
    watchedStoryIds.contains(id)
  }
}
