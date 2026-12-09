//
//  ItemRow.swift
//  TravelScheduleApp
//
//  Created by Данил on 30/11/2026.
//

import SwiftUI

struct ItemRow: View {
  var title: String
  
  var body: some View {
    HStack {
      Text(title)
        .foregroundStyle(.blackYP)
      
      Spacer()
      
      Image(.chevron)
        .renderingMode(.template)
        .resizable()
        .frame(width: 24, height: 24)
        .foregroundStyle(.blackYP)
    }
    .padding(.horizontal, 16)
    .padding(.vertical, 19)
  }
}
