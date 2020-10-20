//
//  HomeView.swift
//  KPlay
//
//  Created by Abdurrouf on 19/10/20.
//  Copyright © 2020 abdurrouf. All rights reserved.
//

import SwiftUI
import SDWebImageSwiftUI

struct HomeView: View {
//  var listGame = [launch]()
  var listGame = [Game]()

  init(listGame: [Game]) {
    self.listGame = listGame
    UITableView.appearance().separatorStyle = .none
  }
  
  static let taskDateFormat: DateFormatter = {
      let formatter = DateFormatter()
//      formatter.dateStyle = .long
      formatter.dateFormat = "yyyy-MM-dd"
      return formatter
  }()
  
  var body: some View {
    VStack {
      List(listGame) { game in
        //        NavigationLink(destination: DetailView(data: data)) {
        VStack {
//          Image("swiftui-button")
//            .resizable()
//            .aspectRatio(contentMode: .fit)
//          GeometryReader { geo in
            WebImage(url: URL(string: game.backgroundImage))
            .resizable()
            .placeholder {
              ActivityIndicator(.constant(true), style: .large)
            }
            .indicator(.activity)
            .transition(.fade(duration: 0.5))
              .scaledToFit()
//            .scaledToFill()
//            .frame(width: geo.size.width)
//              .frame(maxWidth: geo.size.width, alignment: .center)
//              .frame(maxWidth: .infinity, alignment: .center)
//          }
//          .layoutPriority(100)
          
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
//              Text(game.genres != nil ? game.genres!.joined(separator: ", ") : "")
              //.map { String($0) }
//              Text(["tes", "juga"].joined(separator: ", "))
              Text(game.genres.map{ $0.name }.joined(separator: ", "))
                .font(.caption)
                .foregroundColor(.secondary)
//              Text(game.released.toDate()!.toString())
//              Text("Task due date: \((HomeView.taskDateFormat.date(from: game.released)!))")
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
//          .padding([.top, .horizontal])
        /*
         VStack (alignment: .leading) {
         GeometryReader { geo in
         WebImage(url: URL(string: "https://nokiatech.github.io/heif/content/images/ski_jump_1440x960.heic"))
         .resizable()
         .placeholder(Image(systemName: "photo"))
         .indicator(.activity)
         .transition(.fade(duration: 0.5))
         //                .scaledToFill()
         .aspectRatio(contentMode: .fit)
         .frame(width: geo.size.width, height: 50)
         }
         Text(data.mission_name)
         Text(data.details == nil ? "" : data.details!)
         .font(.system(size: 11))
         .foregroundColor(Color.gray)
         }
         */
        //        }
      }
    }
  }
}

extension String {

    func toDate(withFormat format: String = "yyyy-MM-dd")-> Date?{

        let dateFormatter = DateFormatter()
//        dateFormatter.timeZone = TimeZone(identifier: "Asia/Tehran")
//        dateFormatter.locale = Locale(identifier: "fa-IR")
//        dateFormatter.calendar = Calendar(identifier: .gregorian)
        dateFormatter.dateFormat = format
        let date = dateFormatter.date(from: self)

        return date

    }
}

extension Date {

    func toString(withFormat format: String = "dd MMM yyyy") -> String {
//      func toString(withFormat format: String = "EEEE ، d MMMM yyyy") -> String {

        let dateFormatter = DateFormatter()
//        dateFormatter.locale = Locale(identifier: "fa-IR")
//        dateFormatter.timeZone = TimeZone(identifier: "Asia/Tehran")
//        dateFormatter.calendar = Calendar(identifier: .persian)
//        dateFormatter.calendar = Calendar(identifier: .persian)
        dateFormatter.dateFormat = format
        let str = dateFormatter.string(from: self)

        return str
    }
}
