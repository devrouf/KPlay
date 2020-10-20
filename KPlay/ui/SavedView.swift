//
//  SavedView.swift
//  KPlay
//
//  Created by Abdurrouf on 20/10/20.
//  Copyright © 2020 abdurrouf. All rights reserved.
//

import SwiftUI

struct SavedView: View {
//  var games = [GameEntity]()
  @Environment(\.managedObjectContext) var managedObjectContext
  // 1.
  @FetchRequest(
    // 2.
    entity: GameEntity.entity(),
    // 3.
    sortDescriptors: [
      NSSortDescriptor(keyPath: \GameEntity.name, ascending: true)
    ]
    //,predicate: NSPredicate(format: "genre contains 'Action'")
    // 4.
  ) var games: FetchedResults<GameEntity>

  var body: some View {
    VStack {
      List {
        ForEach(games, id: \.self) { g in
          NavigationLink(destination: SavedDetailView(title: g.name!, game: g) { trash in
            self.delete(trash)
          }) {
            Text(g.name!)
              .font(.title)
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

struct SavedView_Previews: PreviewProvider {
  static var previews: some View {
    SavedView()
  }
}
