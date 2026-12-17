//
//  StoryPageView.swift
//  TravelScheduleApp
//
//  Created by Данил on 15/12/2026.
//

import SwiftUI
import Combine

struct StoryPageView: View {
  let model: StoryModel
  
  var body: some View {
    ZStack(alignment: .bottom) {
      
      Image(model.image)
        .resizable()
        .scaledToFill()
        .clipShape(.rect(cornerRadius: 40))
        .padding(.horizontal, 0)
        .padding(.top, 7)
        .padding(.bottom, 17)
      
      VStack(alignment: .leading, spacing: 16) {
        Text(model.title)
          .lineLimit(2)
          .font(.system(size: 34, weight: .bold))
          .multilineTextAlignment(.leading)
        
        Text(model.bodyText)
          .lineLimit(3)
          .font(.system(size: 20, weight: .regular))
          .multilineTextAlignment(.leading)
      }
      .frame(maxWidth: .infinity, alignment: .leading)
      .fixedSize(horizontal: false, vertical: true)
      .padding(.horizontal, 16)
      .padding(.bottom, 40)
      .foregroundStyle(.fullWhiteYP)
    }
    .background(.fullBlackYP)
  }
}
