//
//  FilterRow.swift
//  TravelScheduleApp
//
//  Created by Данил on 05/12/2026.
//

import SwiftUI

struct FilterRow: View {
  let title: String
  let imageSelected: ImageResource
  let imageUnselected: ImageResource
  var isSelected: Bool
  let action: () -> Void
  
  var body: some View {
    HStack {
      Text(title)
        .padding(.vertical, 19)
        .foregroundStyle(.blackYP) 
      Spacer()
      Button {
        action()
      } label: {
        isSelected ?
        Image(imageSelected)
          .renderingMode(.template)
          .foregroundStyle(.blackYP)
        : Image(imageUnselected)
          .renderingMode(.template)
          .foregroundStyle(.blackYP)
      }
    }
    .padding(.horizontal, 16)
  }
}

struct FilterHedear: View {
  let title: String
  var body: some View {
    HStack {
      Text(title)
        .font(.system(size: 24, weight: .bold))
        .foregroundStyle(.blackYP)
    }
    .padding(16)
  }
}
