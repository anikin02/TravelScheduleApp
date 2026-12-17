//
//  CarrierView.swift
//  TravelScheduleApp
//
//  Created by Данил on 07/12/2026.
//

import SwiftUI

struct CarrierView: View {
  let logoCarrierUrl: URL?
  let title: String
  let email: String
  let phoneNumber: String
  
  var body: some View {
    VStack(alignment: .center) {
      AsyncImage(url: logoCarrierUrl) { image in
        image
          .resizable()
          .scaledToFit()
      } placeholder: {
        ProgressView()
      }
      .frame(maxWidth: .infinity)
      .frame(height: 104)
      .padding(.vertical, 16)
      
      VStack(alignment: .leading, spacing: 0) {
        Text(title)
          .font(.system(size: 24, weight: .bold))
          .foregroundStyle(.blackYP)
          .padding(.bottom, 16)
        
        Text("E-mail")
          .font(.system(size: 17, weight: .regular))
          .foregroundStyle(.blackYP)
          .padding(.top, 12)
        Text(email)
          .font(.system(size: 12, weight: .regular))
          .foregroundStyle(.blueYP)
          .padding(.bottom, 12)
        Text("Телефон")
          .foregroundStyle(.blackYP)
          .font(.system(size: 17, weight: .regular))
          .padding(.top, 12)
        Text(phoneNumber)
          .foregroundStyle(.blueYP)
          .padding(.bottom, 12)
          .font(.system(size: 12, weight: .regular))
      }
      .frame(maxWidth: .infinity, alignment: .leading)
    }
    .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)
    .padding(.horizontal, 16)
    .background(.whiteYP)
    .navigationTitle("Информация о перевозчике")
    .navigationBarTitleDisplayMode(.inline)
  }
  
}
