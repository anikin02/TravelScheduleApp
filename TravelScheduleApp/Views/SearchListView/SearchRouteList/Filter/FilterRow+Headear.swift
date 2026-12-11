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
        Image(isSelected ? imageSelected : imageUnselected)
          .renderingMode(.template)
          .foregroundStyle(.blackYP)
      }
    }
    .padding(.horizontal, 16)
  }
}

struct FilterHeadear: View {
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
