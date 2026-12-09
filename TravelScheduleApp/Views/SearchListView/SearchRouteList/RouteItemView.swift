//
//  RouteItem.swift
//  TravelScheduleApp
//
//  Created by Данил on 07/12/2026.
//

import SwiftUI

struct RouteItemView: View {
  let logoCarrierUrl: URL?
  let carrierTitles: String
  let timeFrom: String
  let timeTo: String
  let duration: String
  let transferCityTitle: String?
  let dateText: String
  
  var body: some View {
    VStack() {
      HStack {
        AsyncImage(url: logoCarrierUrl) { image in
          image
            .resizable()
            .scaledToFill()
        } placeholder: {
          ProgressView()
        }
        .frame(width: 38, height: 38)
        .clipShape(.rect(cornerRadius: 12))
        
        VStack(alignment: .leading) {
          Text(carrierTitles)
            .foregroundStyle(.fullBlackYP)
          if let transferCityTitle {
            Text(transferCityTitle)
              .font(.system(size: 12, weight: .regular))
              .foregroundStyle(.redYP)
          }
        }
        
        Spacer()
        
        VStack() {
          Text(dateText)
            .font(.system(size: 12, weight: .regular))
            .foregroundStyle(.fullBlackYP)
          Spacer()
        }
        
      }
      .padding(.top, 14)
      .padding(.leading, 14)
      .padding(.trailing, 8)
      
      HStack() {
        Text(timeFrom)
          .foregroundStyle(.fullBlackYP)
        
        Color.grayYP
          .frame(maxWidth: .infinity)
          .frame(height: 1)
          .padding(.horizontal, 4)
        
        
        Text(duration)
          .font(.system(size: 12))
          .foregroundStyle(.fullBlackYP)
          .lineLimit(1)
          .fixedSize(horizontal: true, vertical: false)
        
        Color.grayYP
          .frame(maxWidth: .infinity)
          .frame(height: 1)
          .padding(.horizontal, 4)
        
        Text(timeTo)
          .foregroundStyle(.fullBlackYP)
      }
      .padding(14)
    }
    .background(.lightGrayYP)
    .clipShape(.rect(cornerRadius: 24))
  }
}
