//
//  SavedView.swift
//  KPlay
//
//  Created by Abdurrouf on 20/10/20.
//  Copyright © 2020 abdurrouf. All rights reserved.
//

import SwiftUI
import SDWebImageSwiftUI

struct SavedView: View {
  @Environment(\.managedObjectContext) var managedObjectContext
  @FetchRequest(
    entity: GameEntity.entity(),
    sortDescriptors: [
      NSSortDescriptor(keyPath: \GameEntity.name, ascending: true)
    ]
  ) var games: FetchedResults<GameEntity>

  var body: some View {
    VStack {
      List {
        ForEach(games, id: \.self) { game in
          ZStack {
            VStack {
              WebImage(url: URL(string: game.backgroundImage!))
                .resizable()
                .placeholder {
                  ActivityIndicator(.constant(true), style: .large)
              }
              .indicator(.activity)
              .transition(.fade(duration: 0.5))
              .scaledToFit()
              
              HStack {
                VStack(alignment: .leading) {
                  Text(game.releaseDate!.toDate()!.toString())
                    .font(.headline)
                    .foregroundColor(.secondary)
                  Text(game.name!)
                    .font(.title)
                    .fontWeight(.black)
                    .foregroundColor(.primary)
                    .lineLimit(3)
                  Text(game.genres!)
                    .font(.caption)
                    .foregroundColor(.secondary)
                }
                .layoutPriority(100)
                Spacer()
                VStack {
                  Image(systemName: "star.fill")
                    .renderingMode(.template)
                    .foregroundColor(.blue)
                  Text(String(game.rating))
                    .font(.body)
                }
                .layoutPriority(1000)
              }
              .padding()
            }
            .cornerRadius(10)
            .overlay(
              RoundedRectangle(cornerRadius: 10)
                .stroke(Color(.sRGB, red: 150/255, green: 150/255, blue: 150/255, opacity: 0.3), lineWidth: 1)
            )
            NavigationLink(destination: SavedDetailView(title: game.name!, game: game) { trash in
              self.delete(trash)
            }) {
              EmptyView()
            }
            .environment(\.managedObjectContext, self.managedObjectContext)
          }
        }
        .onDelete(perform: deleteGame)
      }
    }
    .onAppear {
      UITableView.appearance().separatorStyle = .singleLine
    }
  }
  
  func deleteGame(at offsets: IndexSet) {
    offsets.forEach { index in
      let game = self.games[index]
      self.managedObjectContext.delete(game)
    }
    saveContext()
  }
  
  func delete(_ game: GameEntity) {
    self.managedObjectContext.delete(game)
    saveContext()
  }
  
  func saveContext() {
    do {
      try managedObjectContext.save()
    } catch {
      print("Error saving managed object context: \(error)")
    }
  }
}
