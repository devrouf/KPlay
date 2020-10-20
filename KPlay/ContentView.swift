//
//  ContentView.swift
//  KPlay
//
//  Created by Abdurrouf on 19/10/20.
//  Copyright © 2020 abdurrouf. All rights reserved.
//

import SwiftUI

struct ContentView: View {
  @ObservedObject var fetcher = LaunchDataFetcher()
  @State var presentingModal = false
  
  var body: some View {
    NavigationView {
      VStack {
        if fetcher.isLoading {
          LoadingView()
        } else {
          HomeView(listGame: fetcher.listGame)
        }
      }
      .navigationBarTitle("KPlay")
//      .navigationBarItems(trailing: Button("Profile") { self.presentingModal = true
//      }
      .navigationBarItems(trailing: Button(action: {
        self.presentingModal = true
      }) {
//        Image(systemName: "person.crop.circle")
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
      //      .navigationBarItems(trailing: Button("Profile") {
      //        self.isLoading = !self.isLoading
      //        if self.isLoading {
      //          self.shouldAnimate = false
      //        }
      //      })
    }
  }
}

//struct ContentView_Previews: PreviewProvider {
//  static var previews: some View {
//    ContentView()
//  }
//}
