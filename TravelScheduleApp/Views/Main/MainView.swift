//
//  MainView.swift
//  TravelScheduleApp
//
//  Created by Данил on 27/11/2026.
//

import SwiftUI
import Combine

struct MainView: View {
  @StateObject private var viewModel: MainViewModel = .init()
  
  var body: some View {
    VStack(spacing: 16) {
      HStack {
        VStack(alignment: .leading) {
          CitySelectedButton(text: viewModel.fromText, placeholder: "Откуда") {
            // TODO: - линк на страницу с поиском города
          }
          CitySelectedButton(text: viewModel.fromText, placeholder: "Куда") {
            // TODO: - линк на страницу с поиском города
          }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(.fullWhiteYP)
        .clipShape(RoundedRectangle(cornerRadius: 16))
        .padding(16)
        
        Button {
          viewModel.swap()
        } label: {
          Image(.change)
            .resizable()
            .frame(width: 24, height: 24)
            .padding(6)
        }
        .background(.fullWhiteYP)
        .clipShape(.circle)
        .padding(.horizontal, 16)
      }
      .background(.blueYP)
      .clipShape(RoundedRectangle(cornerRadius: 16))
      .padding(.horizontal, 16)
      .padding(.top, 20)
      
      if viewModel.showButtonSearch() {
        Button {
          // TODO: - линк на экран с результатом поиска
        } label: {
          Text("Найти")
            .font(.system(size: 17, weight: .bold))
            .tint(.fullWhiteYP)
            .padding(.vertical, 20)
            .padding(.horizontal, 47.5)
            .background(.blueYP)
            .clipShape(RoundedRectangle(cornerRadius: 16))
        }
      }
      
      Spacer()
    }
  }
}
