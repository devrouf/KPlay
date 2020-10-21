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
  
  func load(id: Int) {
    let url = URL(string: "https://api.rawg.io/api/games/\(id)")!
    URLSession.shared.dataTask(with: url) {(dataResponse, _, _) in
      do {
        if let jsonData = dataResponse {
          let response = try JSONDecoder().decode(GameResponse.self, from: jsonData)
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
