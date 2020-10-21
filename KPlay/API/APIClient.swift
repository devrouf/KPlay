//
//  APIClient.swift
//  KPlay
//
//  Created by Abdurrouf on 20/10/20.
//  Copyright © 2020 abdurrouf. All rights reserved.
//

import Foundation
import SwiftUI

public class APIClient: ObservableObject {
  @Published var game: GameResponse? = nil
  @Published var isLoading = true
  func load(gameId: Int) {
    let url = URL(string: "https://api.rawg.io/api/games/\(gameId)")!
    URLSession.shared.dataTask(with: url) {(data,response,error) in
      do {
        if let d = data {
          let response = try JSONDecoder().decode(GameResponse.self, from: d)
          DispatchQueue.main.async {
            self.isLoading = false
            self.game = response
          }
        }else {
          print("No Data")
        }
      } catch let parsingError {
        print ("Error", parsingError)
      }
      
    }.resume()
  }
}
