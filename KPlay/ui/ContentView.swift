//
//  ContentView.swift
//  KPlay
//
//  Created by Abdurrouf on 19/10/20.
//  Copyright © 2020 abdurrouf. All rights reserved.
//

import SwiftUI

struct ContentView: View {
  @Environment(\.managedObjectContext) var managedObjectContext
//  // 1.
//  @FetchRequest(
//    // 2.
//    entity: GameEntity.entity(),
//    // 3.
//    sortDescriptors: [
//      NSSortDescriptor(keyPath: \GameEntity.id, ascending: true)
//    ]
//    //,predicate: NSPredicate(format: "genre contains 'Action'")
//    // 4.
//  ) var games: FetchedResults<GameEntity>
  @ObservedObject var fetcher = ListGameClient()
  @State var presentingModal = false
  
  var body: some View {
    NavigationView {
      VStack {
        TabView {
//          SavedView().environment(\.managedObjectContext, managedObjectContext)
//            .tabItem {
//              Image(systemName: "bookmark.fill")
//              Text("Saved")
//          }
          Group {
            if fetcher.isLoading {
              LoadingView()
            } else {
              HomeView(listGame: fetcher.listGame).environment(\.managedObjectContext, managedObjectContext)
            }
          }
            .tabItem {
              Image(systemName: "list.dash")
              Text("Explore")
          }
          SavedView().environment(\.managedObjectContext, managedObjectContext)
            .tabItem {
              Image(systemName: "bookmark.fill")
              Text("Saved")
          }
        }
      }
      .navigationBarTitle("KPlay")
      .navigationBarItems(trailing: Button(action: {
        self.presentingModal = true
      }) {
        Image("omroup")
          .renderingMode(Image.TemplateRenderingMode?.init(Image.TemplateRenderingMode.original))
          .resizable()
          .frame(width: 32.0, height: 32.0)
          .clipShape(Circle())
      }
      .sheet(isPresented: $presentingModal) {
        NavigationView {
          Form {
            ProfileView()
          }
          .navigationBarTitle(Text("Profile"), displayMode: .inline)
          .navigationBarItems(trailing:
            Button("Close") {
              self.presentingModal = false
          })
        }
      })
    }
  }
}
