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
    Button(action: action) {
      Text(text.isEmpty ? placeholder : text)
        .font(.system(size: 17))
        .foregroundStyle(text.isEmpty ? Color.grayYP : Color.fullBlackYP)
    }
    .padding(.horizontal, 16)
    .padding(.vertical, 14)
  }
}
