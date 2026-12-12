//
//  StoryModel.swift
//  TravelScheduleApp
//
//  Created by Данил on 11/12/2026.
//

import SwiftUI

struct StoryModel: Identifiable, Hashable {
  let id: UUID = UUID()
  let title: String
  let bodyText: String
  let image: ImageResource
}
