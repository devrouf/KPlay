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

public class SearchClient: ObservableObject {
//  @Published var listSearch = [Search]()
  @Published var listGame = [Game]()
  @Published var isLoading = true
  
  func load(searchText: String) {
    print("query search", searchText)
    let url = URL(string: "https://api.rawg.io/api/games?search=\(searchText)")!
    URLSession.shared.dataTask(with: url) {(dataResponse, _, _) in
      do {
        if let jsonData = dataResponse {
          let response = try JSONDecoder().decode(SearchResponse.self, from: jsonData)
          DispatchQueue.main.async {
            print("hasil search", response.results.count)
            self.isLoading = false
//            self.listSearch = response.results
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

// MARK: - GameResponse
struct SearchResponse: Codable {
//    let results: [Search]
  let results: [Game]

    enum CodingKeys: String, CodingKey {
        case results
    }
}

// MARK: - Result
struct Search: Codable {
    let slug, name: String
//    let playtime: Int
//    let platforms: [Platform]
//    let stores: [Store]?
//    let released: String
//    let tba: Bool
//    let backgroundImage: String?
//    let rating: Double
//    let ratingTop: Int
//    let ratings: [Rating]
//    let ratingsCount, reviewsTextCount, added: Int
//    let addedByStatus: AddedByStatus?
//    let metacritic: Int?
//    let suggestionsCount, id: Int
    let id: Int
//    let score: String
//    let clip: Clip?
//    let tags: [Tag]
//    let userGame: JSONNull?
//    let reviewsCount: Int
//    let communityRating: Int?
//    let saturatedColor, dominantColor: Color
//    let shortScreenshots: [ShortScreenshot]
//    let parentPlatforms: [Platform]
//    let genres: [Genre]

    enum CodingKeys: String, CodingKey {
        case slug, name, id//, playtime, platforms, stores, released, tba
//        case backgroundImage = "background_image"
//        case rating
//        case ratingTop = "rating_top"
//        case ratings
//        case ratingsCount = "ratings_count"
//        case reviewsTextCount = "reviews_text_count"
//        case added
//        case addedByStatus = "added_by_status"
//        case metacritic
//        case suggestionsCount = "suggestions_count"
//        case id, score, clip, tags
//        case userGame = "user_game"
//        case reviewsCount = "reviews_count"
//        case communityRating = "community_rating"
//        case saturatedColor = "saturated_color"
//        case dominantColor = "dominant_color"
//        case shortScreenshots = "short_screenshots"
//        case parentPlatforms = "parent_platforms"
//        case genres
    }
}

// Now conform to Identifiable
extension Search: Identifiable {
  var gameId: Int { return id }
}
