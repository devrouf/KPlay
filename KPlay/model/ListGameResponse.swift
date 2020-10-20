//
//  ListGameResponse.swift
//  KPlay
//
//  Created by Abdurrouf on 20/10/20.
//  Copyright © 2020 abdurrouf. All rights reserved.
//

import Foundation
import CoreData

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

extension Game {
  func isSaved(_ context: NSManagedObjectContext) -> Bool {
    do {
      let request = NSFetchRequest<GameEntity>(entityName: "GameEntity")
      request.predicate = NSPredicate(format: "id == \(Int16(id))")

      let games = try context.fetch(request)
      return !games.isEmpty
    } catch {}
    return false
  }
  
  func unsave(_ context: NSManagedObjectContext) {
    do {
      let request = NSFetchRequest<GameEntity>(entityName: "GameEntity")
      request.predicate = NSPredicate(format: "id == \(Int16(id))")

      let games = try context.fetch(request)
      if let game = games.first {
        context.delete(game)
        try context.save()
      }
    } catch {}
  }
  
  func save(_ context: NSManagedObjectContext) {
    let newGame = GameEntity(context: context)
    
    newGame.id = Int16(id)
    newGame.name = name
    newGame.releaseDate = released
    newGame.rating = rating
    newGame.backgroundImage = backgroundImage
    newGame.genres = genres.map{ $0.name }.joined(separator: ", ")
    
    do {
      try context.save()
    } catch {
      print("Error saving managed object context: \(error)")
    }
  }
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
