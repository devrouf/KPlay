//
//  GameResponse.swift
//  KPlay
//
//  Created by Abdurrouf on 20/10/20.
//  Copyright © 2020 abdurrouf. All rights reserved.
//

import Foundation

// MARK: - GameResponse
struct GameResponse: Codable {
  let id: Int
  let name: String
  let released: String
  let backgroundImage: String
  let website: String
  let rating: Double
  let ratingTop: Int
  let ratings: [Rating]
  let platforms: [PlatformElement]
  let developers, genres, tags, publishers: [Developer]
  let esrbRating: EsrbRating?
  let descriptionRaw: String
  
  enum CodingKeys: String, CodingKey {
    case id, name
    case released
    case backgroundImage = "background_image"
    case website, rating
    case ratingTop = "rating_top"
    case ratings
    case platforms, developers, genres, tags, publishers
    case esrbRating = "esrb_rating"
    case descriptionRaw = "description_raw"
  }
}

// MARK: - Developer
struct Developer: Codable {
  let id: Int
  let name, slug: String
  let gamesCount: Int
  let imageBackground: String
  
  enum CodingKeys: String, CodingKey {
    case id, name, slug
    case gamesCount = "games_count"
    case imageBackground = "image_background"
  }
}

// MARK: - EsrbRating
struct EsrbRating: Codable {
  let id: Int
  let name, slug: String
}
