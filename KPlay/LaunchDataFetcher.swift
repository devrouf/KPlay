//
//  LaunchDataFetcher.swift
//  KPlay
//
//  Created by Abdurrouf on 19/10/20.
//  Copyright © 2020 abdurrouf. All rights reserved.
//

import Foundation
import SwiftUI

public class LaunchDataFetcher: ObservableObject {
  @Published var launches = [launch]()
  @Published var listGame = [Game]()
  @Published var isLoading = true
  
  init(){
    load()
    launches.append(launch(game_id: 0, mission_name: "coba", details: "details"))
  }
  
  func load() {
    let url = URL(string: "https://api.rawg.io/api/games?page_size=20")!
    URLSession.shared.dataTask(with: url) {(data,response,error) in
      do {
        if let d = data {
          let response = try JSONDecoder().decode(ListGameResponse.self, from: d)
          DispatchQueue.main.async {
            print("berhasil response", response.count)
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
  
  func load2() {
    let url = URL(string: "https://api.spacexdata.com/v3/launches")!
    URLSession.shared.dataTask(with: url) {(data,response,error) in
      do {
        if let d = data {
          let decodedLists = try JSONDecoder().decode([launch].self, from: d)
          DispatchQueue.main.async {
            print(decodedLists)
            self.isLoading = false
            self.launches = decodedLists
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
