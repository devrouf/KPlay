//
//  SearchView.swift
//  KPlay
//
//  Created by Abdurrouf on 21/10/20.
//  Copyright © 2020 abdurrouf. All rights reserved.
//

import SwiftUI
import SDWebImageSwiftUI

struct SearchView: View {
  @Environment(\.managedObjectContext) var managedObjectContext
  @ObservedObject var fetcher = SearchClient()
  @Binding var searchText: String
  
  var body: some View {
    VStack {
      //      List(fetcher.listSearch) { search in
      if fetcher.isLoading {
        Spacer()
        LoadingView()
        Spacer()
      } else {
        List(fetcher.listGame) { game in
          ZStack {
            VStack {
              WebImage(url: URL(string: game.backgroundImage ?? ""))
                .resizable()
                .placeholder {
                  ActivityIndicator(.constant(true), style: .large)
              }
              .indicator(.activity)
              .transition(.fade(duration: 0.5))
              .scaledToFit()
              
              HStack {
                VStack(alignment: .leading) {
                  Text((game.released ?? "").toDate()?.toString() ?? "")
                    .font(.headline)
                    .foregroundColor(.secondary)
                  Text(game.name)
                    .font(.title)
                    .fontWeight(.black)
                    .foregroundColor(.primary)
                    .lineLimit(3)
                  Text(game.genres.map{ $0.name }.joined(separator: ", "))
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
            NavigationLink(destination: DetailView(game: game)) {
              EmptyView()
            }
            .environment(\.managedObjectContext, self.managedObjectContext)
          }
        }
      }
    }
    .onAppear {
      self.fetcher.load(searchText: self.searchText)
    }
  }
}
