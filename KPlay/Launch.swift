//
//  Launch.swift
//  KPlay
//
//  Created by Abdurrouf on 19/10/20.
//  Copyright © 2020 abdurrouf. All rights reserved.
//

import Foundation

struct launch: Codable {
  public var game_id: Int
  public var mission_name: String
  public var details: String?
  
  enum CodingKeys: String, CodingKey {
    case game_id = "flight_number"
    case mission_name = "mission_name"
    case details = "details"
  }
}

// Now conform to Identifiable
extension launch: Identifiable {
  var id: Int { return game_id }
}
