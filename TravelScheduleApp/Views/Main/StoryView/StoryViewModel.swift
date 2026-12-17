//
//  StoryViewModel.swift
//  TravelScheduleApp
//
//  Created by Данил on 17/12/2026.
//

import Combine
import Foundation

private struct Config {
  let timerTickInterval: TimeInterval
  let progressPerTick: CGFloat

  init(
    storiesCount: Int,
    secondsPerStory: TimeInterval = 5,
    timerTickInterval: TimeInterval = 0.05
  ) {
    self.timerTickInterval = timerTickInterval
    self.progressPerTick = 1.0 / CGFloat(storiesCount)
      / secondsPerStory * timerTickInterval
  }
}

protocol StoryDelegate: AnyObject {
  func watchStory(storyIndex: Int)
}

final class StoryViewModel: ObservableObject {
  @Published private(set) var currentStoryIndex: Int
  @Published private(set) var progress: CGFloat
  @Published private(set) var isFinished: Bool = false

  private let stories: [StoryModel]
  private let configuration: Config
  private var cancellable: AnyCancellable?

  private(set) weak var delegate: StoryDelegate?

  var currentStory: StoryModel {
    stories[currentStoryIndex]
  }

  var storiesCount: Int {
    stories.count
  }

  init(
    currentStoryIndex: Int,
    stories: [StoryModel],
    delegate: StoryDelegate? = nil
  ) {
    precondition(stories.indices.contains(currentStoryIndex))

    self.currentStoryIndex = currentStoryIndex
    self.stories = stories
    self.delegate = delegate
    self.configuration = Config(storiesCount: stories.count)
    self.progress = CGFloat(currentStoryIndex) / CGFloat(stories.count)
  }

  func start() {
    guard !isFinished else { return }
    resetTimer()
  }

  func stop() {
    cancellable?.cancel()
    cancellable = nil
  }

  func nextStory() {
    guard !isFinished else { return }

    if currentStoryIndex < stories.count - 1 {
      currentStoryIndex += 1
      resetTimer()
    } else {
      progress = 1
      stop()
      isFinished = true
    }
  }

  func previousStory() {
    guard !isFinished else { return }

    if currentStoryIndex != 0 {
      currentStoryIndex -= 1
    }

    resetTimer()
  }

  private func timerTick() {
    let nextProgress = progress + configuration.progressPerTick
    let sectionEnd = CGFloat(currentStoryIndex + 1)
      / CGFloat(stories.count)

    if nextProgress >= sectionEnd - 0.000000001 {
      nextStory()
    } else {
      progress = nextProgress
    }
  }

  private func resetTimer() {
    stop()

    progress = CGFloat(currentStoryIndex) / CGFloat(stories.count)

    delegate?.watchStory(storyIndex: currentStoryIndex)

    cancellable = Timer
      .publish(
        every: configuration.timerTickInterval,
        on: .main,
        in: .common
      )
      .autoconnect()
      .sink { [weak self] _ in
        self?.timerTick()
      }
  }
}
