//
//  SettingView.swift
//  TravelScheduleApp
//
//  Created by Данил on 27/11/2026.
//

import SwiftUI

struct SettingView: View {
  @StateObject private var viewModel: SettingViewModel = .init()
  
  var body: some View {
    VStack {
      VStack {
        HStack {
          Text("Темная тема")
            .padding(.vertical, 19)
          Spacer()
          Toggle("", isOn: $viewModel.isDarkTheme)
            .tint(.blueYP)
        }
        
        Button {
          viewModel.errorState = nil
          viewModel.showUserAgreement = true
        } label: {
          HStack {
            Text("Пользовательское соглашение")
              .padding(.vertical, 19)
            Spacer()
            Image(.chevron)
              .renderingMode(.template)
              .resizable()
              .frame(width: 24, height: 24)
          }
        }
        .fullScreenCover(isPresented: $viewModel.showUserAgreement) {
          NavigationStack {
            Group {
              if let errorState = viewModel.errorState {
                errorState.view
              } else if let url = URL(
                string: "https://yandex.ru/legal/practicum_offer/ru/"
              ) {
                UserAgreementWebView(url: url) { error in
                  viewModel.errorState = error
                }
              } else {
                ErrorState.serverError.view
              }
            }
            .navigationTitle("Пользовательское соглашение")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
              ToolbarItem(placement: .topBarLeading) {
                Button {
                  viewModel.showUserAgreement = false
                } label: {
                  Image(systemName: "chevron.left")
                    .fontWeight(.semibold)
                    .foregroundStyle(Color.blackYP)
                }
              }
            }
          }
        }
      }
      
      Spacer()
      
      VStack(spacing: 16) {
        Text("Приложение использует API «Яндекс.Расписания»")
        Text("Версия 1.0 (beta)")
      }
      .font(.system(size: 12))
    }
    .foregroundStyle(.blackYP)
    .padding(.horizontal, 16)
    .padding(.vertical, 24)
  }
}

#Preview {
  SettingView()
}
