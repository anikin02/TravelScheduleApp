//
//  CitySelectedButton.swift
//  TravelScheduleApp
//
//  Created by Данил on 28/11/2026.
//

import SwiftUI

struct CitySelectedButton: View {
  let text: String
  let placeholder: String
  let action: () -> Void

  var body: some View {
    Button {
      action()
    } label: {
      Text(text.isEmpty ? placeholder : text)
        .lineLimit(1)
        .font(.system(size: 17))
        .foregroundStyle(text.isEmpty ? Color.grayYP : Color.fullBlackYP)
        .frame(maxWidth: .infinity, alignment: .leading)
    }
    .padding(.horizontal, 16)
    .padding(.vertical, 14)
  }
}
