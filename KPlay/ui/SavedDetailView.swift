//
//  SavedDetailView.swift
//  KPlay
//
//  Created by Abdurrouf on 20/10/20.
//  Copyright © 2020 abdurrouf. All rights reserved.
//

import SwiftUI
import SDWebImageSwiftUI

struct SavedDetailView: View {
  var title: String
  var game: GameEntity
  @State private var showingAlert = false
  @Environment(\.presentationMode) var presentationMode
  let callDelete: (GameEntity) -> Void
  @State private var isDelete = false

  var body: some View {
    ScrollView {
      VStack {
        if isDelete {
          Text("Deleted")
        } else {
          WebImage(url: URL(string: game.backgroundImage!))
            .onSuccess { image, data, cacheType in
          }
          .resizable()
          .placeholder(Image(systemName: "photo"))
          .placeholder {
            ActivityIndicator(.constant(true), style: .large)
          }
          .indicator(.activity)
          .transition(.fade(duration: 0.5))
          .scaledToFit()
          
          VStack(alignment: .leading) {
            Text("Rating")
              .font(.headline)
              .foregroundColor(.secondary)
            Text(String(game.rating))
              .font(.title)
          }
          .frame(minWidth: 0, maxWidth: .infinity, alignment: .leading)
          .padding()
          
          VStack(alignment: .leading) {
            Text("Release date")
              .font(.headline)
              .foregroundColor(.secondary)
            Text(game.releaseDate!.toDate()!.toString())
              .font(.title)
          }
          .frame(minWidth: 0, maxWidth: .infinity, alignment: .leading)
          .padding(.horizontal)
          
          VStack(alignment: .leading) {
            Text("Genres")
              .font(.headline)
              .foregroundColor(.secondary)
            Text(game.genres!)
              .font(.title)
          }
          .frame(minWidth: 0, maxWidth: .infinity, alignment: .leading)
          .padding()
          //
          //        HStack(alignment: .top) {
          //          VStack(alignment: .leading) {
          //            Text("Release date")
          //              .font(.headline)
          //              .foregroundColor(.secondary)
          //            Text(game.releaseDate!.toDate()!.toString())
          //              .font(.title)
          //          }
          //          .frame(minWidth: 0, maxWidth: .infinity, alignment: .leading)
          //          VStack(alignment: .leading) {
          //            Text("Rating")
          //              .font(.headline)
          //              .foregroundColor(.secondary)
          //            Text(String(game.rating))
          //              .font(.title)
          //          }
          //          .frame(minWidth: 0, maxWidth: .infinity, alignment: .leading)
          //        }
          //        .padding()
        }
      }
    }
    .navigationBarTitle(title)
    .navigationBarItems(trailing: Button(action: {
      self.showingAlert = true
    }) {
//      Text("Delete")
      Image(systemName: "bookmark.fill")
    }
    .alert(isPresented: $showingAlert) {
      //        Alert(title: Text("Important message"), message: Text("Wear sunscreen"), dismissButton: .default(Text("Got it!")))
      Alert(title: Text("Are you sure you want to delete this?"), message: Text("There is no undo"), primaryButton: .destructive(Text("Delete")) {
        print("Deleting...")
        self.presentationMode.wrappedValue.dismiss()
        self.isDelete = true
        self.callDelete(self.game)
        }, secondaryButton: .cancel())
    })
  }
}
