//
//  ListGameResponse.swift
//  KPlay
//
//  Created by Abdurrouf on 20/10/20.
//  Copyright © 2020 abdurrouf. All rights reserved.
//

import Foundation

// MARK: - ListGameResponse
struct ListGameResponse: Codable {
  let results: [Game]
  
  enum CodingKeys: String, CodingKey {
    case results
  }
}

// MARK: - Result
struct Game: Codable {
  let gameId: Int
  let slug, name, released: String
  let backgroundImage: String
  let rating: Double
  let genres: [Genre]
  
  enum CodingKeys: String, CodingKey {
    case slug, name, released
    case gameId = "id"
    case backgroundImage = "background_image"
    case rating
    case genres
  }
}

// Now conform to Identifiable
extension Game: Identifiable {
  var id: Int { return gameId }
}

// MARK: - Genre
struct Genre: Codable {
  let id: Int
  let name: String
  
  enum CodingKeys: String, CodingKey {
    case id, name
  }
}

// MARK: - PlatformElement
struct PlatformElement: Codable {
  let platform: PlatformPlatform
  
  enum CodingKeys: String, CodingKey {
    case platform
  }
}

// MARK: - PlatformPlatform
struct PlatformPlatform: Codable {
  let id: Int
  let name, slug: String

  enum CodingKeys: String, CodingKey {
    case id, name, slug//, image
  }
}

// MARK: - Rating
struct Rating: Codable {
  let id: Int
  let title: Title
  let count: Int
  let percent: Double
}

enum Title: String, Codable {
  case exceptional = "exceptional"
  case meh = "meh"
  case recommended = "recommended"
  case skip = "skip"
}
