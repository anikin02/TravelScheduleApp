//
//  StoryView.swift
//  TravelScheduleApp
//
//  Created by Данил on 16/12/2026.
//

import SwiftUI
import Combine

private struct Config {
  let timerTickInterval: TimeInterval
  let progressPerTick: CGFloat
  
  init(
    storiesCount: Int,
    secondsPerStory: TimeInterval = 5,
    timerTickInternal: TimeInterval = 0.05
  ) {
    self.timerTickInterval = timerTickInternal
    self.progressPerTick = Config.makeProgressPerTick(
      storiesCount: storiesCount,
      secondsPerStory: secondsPerStory,
      timerTickInternal: timerTickInternal)
  }
  
  private static func makeProgressPerTick(
    storiesCount: Int,
    secondsPerStory: TimeInterval,
    timerTickInternal: TimeInterval) -> Double {
    guard Double(storiesCount) * secondsPerStory * timerTickInternal != 0 else { return 0 }
    
    return 1.0 / CGFloat(storiesCount) / secondsPerStory * timerTickInternal
  }
}

protocol StoryDelegate {
  func watchStory(storyIndex: Int)
}

struct StoryView: View {
  @State var currentStoryIndex: Int
  @Environment(\.dismiss) private var dismiss
  @State private var progress: CGFloat = 0
  @State private var timer: Timer.TimerPublisher
  @State private var cancellable: Cancellable?
  private let stories: [StoryModel]
  private let configuration: Config
  private var currentStory: StoryModel {
    stories[currentStoryIndex]
  }
  private let delegate: StoryDelegate?
  
  init(currentStoryIndex: Int,
       stories: [StoryModel],
       delegate: StoryDelegate? = nil) {
    self.currentStoryIndex = currentStoryIndex
    self.stories = stories
    self.delegate = delegate
    self.configuration = Config(storiesCount: stories.count)
    timer = Self.createTimer(configuration: configuration)
  }
  
  var body: some View {
    ZStack(alignment: .topTrailing) {
      StoryPageView(model: currentStory)
      
      ProgressBar(numberOfSections: stories.count, progress: progress)
        .padding(.top, 35)
        .padding(.horizontal, 12)
      
      navigationArea
      
      closeButton
        .padding(.top, 57)
        .padding(.horizontal, 12)
    }
    .animation(.easeInOut(duration: 0.2), value: currentStoryIndex)
    .onAppear {
      resetTimer()
    }
    .onDisappear {
      cancellable?.cancel()
    }
    .onReceive(timer) { _ in
      timerTick()
    }
  }
  
  private var navigationArea: some View {
    HStack(spacing: 0) {
      Color.clear
        .contentShape(Rectangle())
        .onTapGesture {
          previousStory()
        }
      Color.clear
        .contentShape(Rectangle())
        .onTapGesture {
          nextStory()
        }
    }
    .gesture(
      DragGesture(minimumDistance: 30)
        .onEnded { value in
          let horizontal = value.translation.width
          let vertical = value.translation.height
          
          if abs(horizontal) > abs(vertical) {
            if horizontal < -30 {
              nextStory()
            } else if horizontal > 30 {
              previousStory()
            }
          } else if vertical > 80 {
            dismiss()
          }
          
        }
    )
  }
  
  private var closeButton: some View {
    Button {
      dismiss()
    } label: {
      Image(.close)
        .renderingMode(.template)
        .resizable()
        .frame(width: 24, height: 24)
        .foregroundStyle(.fullWhiteYP)
        .padding(3)
        .background(.fullBlackYP)
        .clipShape(.circle)
    }
  }
  
  private func timerTick() {
    let nextProgress = progress + configuration.progressPerTick
    let sectionEnd = CGFloat(currentStoryIndex + 1) / CGFloat(stories.count)
    
    if nextProgress >= sectionEnd - 0.000000001 {
      nextStory()
    } else {
      progress = nextProgress
    }
  }
  
  private func nextStory() {
    if currentStoryIndex < stories.count - 1 {
      currentStoryIndex += 1
      resetTimer()
    } else {
      progress = 1
      cancellable?.cancel()
      dismiss()
    }
  }
  
  private func previousStory() {
    if currentStoryIndex != 0 {
      currentStoryIndex -= 1
    }
    resetTimer()
  }
  
  private static func createTimer(configuration: Config) -> Timer.TimerPublisher {
    Timer.publish(every: configuration.timerTickInterval, on: .main, in: .common)
  }
  
  private func resetTimer() {
    cancellable?.cancel()
    
    timer = Self.createTimer(configuration: configuration)
    progress = CGFloat(currentStoryIndex) / CGFloat(stories.count)
    delegate?.watchStory(storyIndex: currentStoryIndex)
    
    cancellable = timer.connect()
  }
}
