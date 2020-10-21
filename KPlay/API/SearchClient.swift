//
//  SearchClient.swift
//  KPlay
//
//  Created by Abdurrouf on 22/10/20.
//  Copyright © 2020 abdurrouf. All rights reserved.
//

import Foundation

public class SearchClient: ObservableObject {
  @Published var listGame = [Game]()
  @Published var isLoading = true
  
  func load(searchText: String) {
    let url = URL(string: "https://api.rawg.io/api/games?search=\(searchText)")!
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
