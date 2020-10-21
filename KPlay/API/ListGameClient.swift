//
//  LaunchDataFetcher.swift
//  KPlay
//
//  Created by Abdurrouf on 19/10/20.
//  Copyright © 2020 abdurrouf. All rights reserved.
//

import Foundation
import SwiftUI

public class ListGameClient: ObservableObject {
  @Published var listGame = [Game]()
  @Published var isLoading = true
  
  init(){
    load()
  }
  
  func load() {
    let url = URL(string: "https://api.rawg.io/api/games?page_size=20")!
    URLSession.shared.dataTask(with: url) {(dataResponse, _, _) in
      do {
        if let jsonData = dataResponse {
          let response = try JSONDecoder().decode(ListGameResponse.self, from: jsonData)
          DispatchQueue.main.async {
            self.isLoading = false
            self.listGame = response.results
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

