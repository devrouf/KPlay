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
  @ObservedObject var fetcher = ListGameClient()
  @State var presentingModal = false
  @State private var searchText = ""
  @State private var searchQuery = ""
  @State var isUpdateProfile = false

  var body: some View {
    NavigationView {
      VStack {
        TabView {
          VStack {
            SearchBar(text: $searchText) { searchQuery in
              self.searchQuery = searchQuery
            }
            .padding(EdgeInsets(top: 8.0, leading: 0, bottom: 0, trailing: 0))
            if fetcher.isLoading {
              Spacer()
              LoadingView()
              Spacer()
            } else {
              if self.searchText.isEmpty {
                HomeView(listGame: fetcher.listGame).environment(\.managedObjectContext, managedObjectContext)
                  .onAppear {
                    self.searchQuery = ""
                }
              } else {
                if searchQuery.isEmpty {
                  Spacer()
                  Text("Press return on keyboard to search")
                  Spacer()
                  Spacer()
                } else {
                  SearchView(searchText: $searchQuery)
                }
              }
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
          .navigationBarItems(leading:
            Button("Edit") {
              self.isUpdateProfile = true
          }, trailing:
            Button("Close") {
              self.presentingModal = false
          })
          .sheet(isPresented: self.$isUpdateProfile) {
            UpdateProfileView()
          }
        }
      })
    }
  }
}
