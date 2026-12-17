//
//  StoryCardView.swift
//  TravelScheduleApp
//
//  Created by Данил on 15/12/2026.
//

import SwiftUI

struct StoryCardView: View {
  let model: StoryModel
  
  var body: some View {
    ZStack(alignment: .bottom) {
      Image(model.image)
        .resizable()
        .scaledToFill()
        .frame(width: 92, height: 140)
        .clipped()
      
      Text(model.title)
        .font(.system(size: 12, weight: .regular))
        .foregroundStyle(.fullWhiteYP)
        .multilineTextAlignment(.leading)
        .lineLimit(3)
        .truncationMode(.tail)
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(.horizontal, 8)
        .padding(.bottom, 12)
      
    }
    .frame(width: 92, height: 140)
    .clipShape(.rect(cornerRadius: 16))
  }
}
