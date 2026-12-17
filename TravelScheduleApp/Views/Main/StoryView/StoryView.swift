import SwiftUI

struct StoryView: View {
  @StateObject private var viewModel: StoryViewModel
  @Environment(\.dismiss) private var dismiss
  
  init(currentStoryIndex: Int,
       stories: [StoryModel],
       delegate: StoryDelegate? = nil) {
    _viewModel = StateObject(
      wrappedValue: StoryViewModel(
        currentStoryIndex: currentStoryIndex,
        stories: stories,
        delegate: delegate
      )
    )
  }
  
  var body: some View {
    ZStack(alignment: .topTrailing) {
      StoryPageView(model: viewModel.currentStory)
      
      ProgressBar(
        numberOfSections: viewModel.storiesCount,
        progress: viewModel.progress
      )
      .padding(.top, 35)
      .padding(.horizontal, 12)
      
      navigationArea
      
      closeButton
        .padding(.top, 57)
        .padding(.horizontal, 12)
    }
    .animation(
      .easeInOut(duration: 0.2),
      value: viewModel.currentStoryIndex
    )
    .onAppear {
      viewModel.start()
    }
    .onDisappear {
      viewModel.stop()
    }
    .onChange(of: viewModel.isFinished) { _, isFinished in
      if isFinished {
        dismiss()
      }
    }
  }
  
  private var navigationArea: some View {
    HStack(spacing: 0) {
      Color.clear
        .contentShape(Rectangle())
        .onTapGesture {
          viewModel.previousStory()
        }
      
      Color.clear
        .contentShape(Rectangle())
        .onTapGesture {
          viewModel.nextStory()
        }
    }
    .gesture(
      DragGesture(minimumDistance: 30)
        .onEnded { value in
          let horizontal = value.translation.width
          let vertical = value.translation.height
          
          if abs(horizontal) > abs(vertical) {
            if horizontal < -30 {
              viewModel.nextStory()
            } else if horizontal > 30 {
              viewModel.previousStory()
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
}
