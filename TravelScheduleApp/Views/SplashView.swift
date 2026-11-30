//
//  SplashView.swift
//  TravelScheduleApp
//
//  Created by Данил on 27/11/2026.
//

import SwiftUI

struct SplashView: View {
  var body: some View {
    VStack(alignment: .center) {
      Image(.launchScreen)
        .resizable()
        .ignoresSafeArea()
        .scaledToFill()
    }
    .ignoresSafeArea()
  }
}

#Preview {
  SplashView()
}
