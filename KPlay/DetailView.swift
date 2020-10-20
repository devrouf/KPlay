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
  var data: launch
  
  var body: some View {
    VStack {
      Text(data.mission_name)
      WebImage(url: URL(string: "https://nokiatech.github.io/heif/content/images/ski_jump_1440x960.heic"))
      .onSuccess { image, data, cacheType in
      }
      .resizable()
      .placeholder(Image(systemName: "photo"))
      .placeholder {
          Rectangle().foregroundColor(.gray)
      }
      .indicator(.activity)
      .transition(.fade(duration: 0.5))
      .scaledToFit()
      .frame(width: 300, height: 300, alignment: .center)
    }
  }
}

//struct DetailView_Previews: PreviewProvider {
//  static var previews: some View {
//    //DetailView()
//  }
//}
