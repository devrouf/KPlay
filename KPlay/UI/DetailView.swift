//
//  DetailView.swift
//  KPlay
//
//  Created by Abdurrouf on 19/10/20.
//  Copyright © 2020 abdurrouf. All rights reserved.
//

import SwiftUI
import SDWebImageSwiftUI

struct DetailView: View {
  @Environment(\.managedObjectContext) var managedObjectContext
  @ObservedObject var fetcher = APIClient()
  var game: Game
  @State var isExpanded = false
  @State var isSaved = false
  @State private var showingAlert = false
  
  var line: some View {
    VStack { Divider() }.padding(.horizontal)
  }
  
  var body: some View {
    VStack {
      if fetcher.isLoading {
        LoadingView()
      }
      if fetcher.game != nil {
        ScrollView {
          VStack {
            WebImage(url: URL(string: self.fetcher.game!.backgroundImage))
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
              Text("About")
                .font(.headline)
                .foregroundColor(.secondary)
              Text(fetcher.game!.descriptionRaw)
                .lineLimit(isExpanded ? nil : 3)
                .overlay(
                  GeometryReader { proxy in
                    Button(action: {
                      self.isExpanded.toggle()
                    }) {
                      Text(self.isExpanded ? "Less" : "More")
                        .font(.caption).bold()
                        .padding(.leading, 8.0)
                        .padding(.top, 4.0)
                        .background(Color.white)
                    }
                    .frame(width: proxy.size.width, height: proxy.size.height, alignment: .bottomTrailing)
                  }
              )
            }
            .frame(minWidth: 0, maxWidth: .infinity, alignment: .leading)
            .padding(.horizontal)
            
            line
            
            HStack(alignment: .bottom) {
              VStack(alignment: .center) {
                Text("\(fetcher.game!.ratings.sorted{ $0.percent > $1.percent }.first!.title)")
                  .font(.system(size: 20))
                Text("\(fetcher.game!.ratings.sorted{ $0.percent > $1.percent }.first!.count) ratings")
                  .font(.headline)
                  .foregroundColor(.secondary)
              }
              .frame(minWidth: 0, maxWidth: .infinity, alignment: .center)
              VStack(alignment: .center) {
                Text(String(fetcher.game!.rating))
                  .font(.largeTitle)
                Text("Rating")
                  .font(.headline)
                  .foregroundColor(.secondary)
              }
              .frame(minWidth: 0, maxWidth: .infinity, alignment: .center)
              VStack(alignment: .center) {
                Text("#\(fetcher.game!.ratingTop)")
                  .font(.largeTitle)
                Text("Rating Top")
                  .font(.headline)
                  .foregroundColor(.secondary)
              }
              .frame(minWidth: 0, maxWidth: .infinity, alignment: .center)
            }
            .padding(.horizontal)
            
            line
            
            HStack(alignment: .top) {
              VStack(alignment: .leading) {
                Text("Platforms")
                  .font(.headline)
                  .foregroundColor(.secondary)
                Text(fetcher.game!.platforms.map{ $0.platform.name }.joined(separator: ", "))
              }
              .frame(minWidth: 0, maxWidth: .infinity, alignment: .leading)
              VStack(alignment: .leading) {
                Text("Genres")
                  .font(.headline)
                  .foregroundColor(.secondary)
                Text(fetcher.game!.genres.map{ $0.name }.joined(separator: ", "))
              }
              .frame(minWidth: 0, maxWidth: .infinity, alignment: .leading)
            }
            .padding(.horizontal)
            
            HStack(alignment: .top) {
              VStack(alignment: .leading) {
                Text("Release date")
                  .font(.headline)
                  .foregroundColor(.secondary)
                Text(fetcher.game!.released.toDate()!.toString())
              }
              .frame(minWidth: 0, maxWidth: .infinity, alignment: .leading)
              VStack(alignment: .leading) {
                Text("Developers")
                  .font(.headline)
                  .foregroundColor(.secondary)
                Text(fetcher.game!.developers.map{ $0.name }.joined(separator: ", "))
              }
              .frame(minWidth: 0, maxWidth: .infinity, alignment: .leading)
            }
            .padding()
            
            HStack(alignment: .top) {
              VStack(alignment: .leading) {
                Text("Publisher")
                  .font(.headline)
                  .foregroundColor(.secondary)
                Text(fetcher.game!.publishers.map{ $0.name }.joined(separator: ", "))
              }
              .frame(minWidth: 0, maxWidth: .infinity, alignment: .leading)
              VStack(alignment: .leading) {
                Text("Developers")
                  .font(.headline)
                  .foregroundColor(.secondary)
                Text(fetcher.game!.esrbRating?.name ?? "")
              }
              .frame(minWidth: 0, maxWidth: .infinity, alignment: .leading)
            }
            .padding(.horizontal)
            
            VStack(alignment: .leading) {
              Text("Tags")
                .font(.headline)
                .foregroundColor(.secondary)
              Text(fetcher.game!.tags.map{ $0.name }.joined(separator: ", "))
            }
            .frame(minWidth: 0, maxWidth: .infinity, alignment: .leading)
            .padding()
            
            VStack(alignment: .leading) {
              Text("Website")
                .font(.headline)
                .foregroundColor(.secondary)
              Text(fetcher.game!.website)
            }
            .frame(minWidth: 0, maxWidth: .infinity, alignment: .leading)
            .padding(.horizontal)
            .padding(EdgeInsets(top: 0, leading: 0, bottom: 32, trailing: 0))
          }
        }
      }
    }
    .onAppear {
      self.fetcher.load(id: self.game.id)
      self.isSaved = self.game.isSaved(self.managedObjectContext)
    }
    .navigationBarTitle(self.game.name)
    .navigationBarItems(trailing:
      Button(action: {
        if self.isSaved {
          self.game.unsave(self.managedObjectContext)
        } else {
          self.game.save(self.managedObjectContext)
          self.showingAlert = true
        }
        self.isSaved = self.game.isSaved(self.managedObjectContext)
      }) {
        if self.isSaved {
          Image(systemName: "bookmark.fill")
        } else {
          Image(systemName: "bookmark")
        }
    })
    .alert(isPresented: $showingAlert) {
      Alert(title: Text("Success Saved"), message: Text("Check \(game.name) at tab saved."), dismissButton: .default(Text("Got it!")))
    }
  }
}
