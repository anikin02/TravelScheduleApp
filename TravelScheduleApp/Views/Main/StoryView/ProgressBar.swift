//
//  ProgressBar.swift
//  TravelScheduleApp
//
//  Created by Данил on 16/12/2026.
//

import SwiftUI

extension CGFloat {
  static let progressBarCornerRadius: CGFloat = 6
  static let progressBarHeight: CGFloat = 6
}

struct ProgressBar: View {
  let numberOfSections: Int
  let progress: CGFloat
  
  var body: some View {
    GeometryReader { geometry in
      ZStack(alignment: .leading) {
        RoundedRectangle(cornerRadius: .progressBarCornerRadius)
          .frame(width: geometry.size.width, height: .progressBarHeight)
          .foregroundColor(.white)
        
        RoundedRectangle(cornerRadius: .progressBarCornerRadius)
          .frame(
            width: min(
              progress * geometry.size.width,
              geometry.size.width
            ),
            height: .progressBarHeight
          )
          .foregroundColor(.blueYP)
      }
      .mask {
        MaskView(numberOfSections: numberOfSections)
      }
    }
  }
}

private struct MaskFragmentView: View {
  var body: some View {
    RoundedRectangle(cornerRadius: 6)
      .fixedSize(horizontal: false, vertical: true)
      .frame(height: 6)
      .foregroundStyle(.white)
  }
}

private struct MaskView: View {
  let numberOfSections: Int
  
  var body: some View {
    HStack {
      ForEach(0..<numberOfSections, id: \.self) { _ in
        MaskFragmentView()
      }
    }
  }
}
