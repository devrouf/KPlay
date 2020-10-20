//
//  HomeView.swift
//  KPlay
//
//  Created by Abdurrouf on 19/10/20.
//  Copyright © 2020 abdurrouf. All rights reserved.
//

import SwiftUI
import SDWebImageSwiftUI
import CoreData

struct HomeView: View {
  @Environment(\.managedObjectContext) var managedObjectContext
  var listGame = [Game]()
  
  init(listGame: [Game]) {
    self.listGame = listGame
//    UITableView.appearance().separatorStyle = .none
  }
  
  var body: some View {
    VStack {
      List(listGame) { game in
        ZStack {
          VStack {
            WebImage(url: URL(string: game.backgroundImage))
              .resizable()
              .placeholder {
                ActivityIndicator(.constant(true), style: .large)
            }
            .indicator(.activity)
            .transition(.fade(duration: 0.5))
            .scaledToFit()
            
            HStack {
              VStack(alignment: .leading) {
                Text(game.released.toDate()!.toString())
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
          .hidden()
          .environment(\.managedObjectContext, self.managedObjectContext)
        }
      }
    }
    .onAppear {
      UITableView.appearance().separatorStyle = .none
    }
  }
}

extension String {
  
  func toDate(withFormat format: String = "yyyy-MM-dd")-> Date?{
    let dateFormatter = DateFormatter()
    dateFormatter.dateFormat = format
    let date = dateFormatter.date(from: self)
    
    return date
    
  }
}

extension Date {
  
  func toString(withFormat format: String = "dd MMM yyyy") -> String {
    let dateFormatter = DateFormatter()
    dateFormatter.dateFormat = format
    let str = dateFormatter.string(from: self)
    
    return str
  }
}
