//
//  ErrorView.swift
//  TravelScheduleApp
//
//  Created by Данил on 06/12/2026.
//

import SwiftUI

enum ErrorState {
  case internetError
  case serverError
  
  var view: ErrorView {
    switch self {
      case .internetError:
        ErrorView(errorImage: .noInternet, errorTitle: "Нет интернета")
      case .serverError:
        ErrorView(errorImage: .serverError, errorTitle: "Ошибка сервера")
    }
  }
}

struct ErrorView: View {
  let errorImage: ImageResource
  let errorTitle: String
  
  var body: some View {
    VStack(alignment: .center, spacing: 16) {
      Image(errorImage)
      Text(errorTitle)
        .font(.system(size: 24, weight: .bold))
        .foregroundStyle(.blackYP)
    }
    .frame(maxWidth: .infinity, maxHeight: .infinity)
    .background(.whiteYP)
  }
}

#Preview {
  ErrorState.serverError.view
}
