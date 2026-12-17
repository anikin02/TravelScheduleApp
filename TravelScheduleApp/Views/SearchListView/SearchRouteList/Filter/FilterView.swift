//
//  FilterView.swift
//  TravelScheduleApp
//
//  Created by Данил on 04/12/2026.
//

import SwiftUI

protocol FilterDelegate: AnyObject {
  func routesFilter(_ filter: RoutesFilter)
}

struct FilterView: View {
  @State private var filter: RoutesFilter
  weak var delegate: FilterDelegate?
  @Environment(\.dismiss) private var dismiss
  
  init(filter: RoutesFilter = .init(), delegate: FilterDelegate? = nil) {
    _filter = State(initialValue: filter)
    self.delegate = delegate
  }
  
  var body: some View {
    ZStack(alignment: .bottom) {
      List {
        FilterHeadear(title: "Время отправления")
          .listRowSeparator(.hidden)
          .listRowInsets(EdgeInsets())
          .listRowBackground(Color.whiteYP)
        ForEach(DepartureTime.allCases) { time in
          FilterRow(title: time.title,
                    imageSelected: .checkboxTrue,
                    imageUnselected: .checkboxFalse,
                    isSelected: filter.departureTimes.contains(time)) {
            if filter.departureTimes.contains(time) {
              filter.departureTimes.remove(time)
            } else {
              filter.departureTimes.insert(time)
            }
          }
                    .listRowBackground(Color.whiteYP)
                    .listRowSeparator(.hidden)
                    .listRowInsets(EdgeInsets())
        }
        
        FilterHeadear(title: "Показывать варианты с пересадками")
          .listRowSeparator(.hidden)
          .listRowInsets(EdgeInsets())
          .listRowBackground(Color.whiteYP)
        ForEach(TransfersOption.allCases) { option in
          FilterRow(title: option.title, imageSelected: .radioTrue, imageUnselected: .radioFalse,isSelected: filter.transfers == option) {
            filter.transfers = filter.transfers == option ? nil : option
          }
          .listRowSeparator(.hidden)
          .listRowInsets(EdgeInsets())
          .listRowBackground(Color.whiteYP)
        }
      }
      .listStyle(.plain)
      .scrollContentBackground(.hidden)
      .background(.whiteYP)
      .contentMargins(.bottom, 92, for: .scrollContent) 
      
      Button {
        delegate?.routesFilter(filter)
        dismiss()
      } label: {
        Text("Применить")
          .font(.system(size: 17, weight: .bold))
          .foregroundStyle(.fullWhiteYP)
          .padding(.vertical, 20)
          .frame(maxWidth: .infinity)
          .background(.blueYP)
          .clipShape(.rect(cornerRadius: 16))
          .padding(.horizontal, 16)
          .padding(.bottom, 24)
      }
    }
  }
}

#Preview {
  FilterView()
}
