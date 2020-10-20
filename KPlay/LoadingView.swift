//
//  LoadingView.swift
//  KPlay
//
//  Created by Abdurrouf on 19/10/20.
//  Copyright © 2020 abdurrouf. All rights reserved.
//

import SwiftUI

struct LoadingView: View {
  @State private var shouldAnimate = false
//  @State var isLoading = true
  
  var body: some View {
//    NavigationView {
//      VStack {
//        if isLoading {
          HStack {
            Circle()
              .fill(Color.blue)
              .frame(width: 20, height: 20)
              .scaleEffect(shouldAnimate ? 1.0 : 0.5)
              .animation(Animation.easeInOut(duration: 0.5).repeatForever())
            Circle()
              .fill(Color.blue)
              .frame(width: 20, height: 20)
              .scaleEffect(shouldAnimate ? 1.0 : 0.5)
              .animation(Animation.easeInOut(duration: 0.5).repeatForever().delay(0.3))
            Circle()
              .fill(Color.blue)
              .frame(width: 20, height: 20)
              .scaleEffect(shouldAnimate ? 1.0 : 0.5)
              .animation(Animation.easeInOut(duration: 0.5).repeatForever().delay(0.6))
          }
          .onAppear {
            self.shouldAnimate = true
          }
//        } else {
//          Text("Hello World")
//        }
//      }
//      .navigationBarTitle("KPlay")
//      .navigationBarItems(trailing: Button("Profile") {
//        self.isLoading = !self.isLoading
//        if self.isLoading {
//          self.shouldAnimate = false
//        }
//      })
//    }
  }
}

//struct LoadingView_Previews: PreviewProvider {
//    static var previews: some View {
//        LoadingView()
//    }
//}
