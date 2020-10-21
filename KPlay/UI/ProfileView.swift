//
//  ProfileView.swift
//  KPlay
//
//  Created by Abdurrouf on 19/10/20.
//  Copyright © 2020 abdurrouf. All rights reserved.
//

import SwiftUI

struct ProfileView: View {
  var body: some View {
    VStack {
      VStack {
        Image("omroup")
          .resizable()
          .frame(width: 200.0, height: 200.0)
          .clipShape(Circle())
        Text("Abdurrouf")
          .font(.title)
      }
      Spacer()
        .frame(height: 16)
      ProfileItemView(title: "Email", subtitle: "roufroufrouf@gmail.com")
      Spacer()
        .frame(height: 10)
      ProfileItemView(title: "No Telp", subtitle: "0857 9022 3388")
      Spacer()
        .frame(height: 24)
      VStack {
        Text("History")
          .foregroundColor(Color.gray)
          .font(.headline)
        List {
          ProfileHistoryView(title: "Submission 1", date: "20-10-2020")
        }
      }
    }
  }
}

struct ProfileItemView: View {
  var title: String
  var subtitle: String
  
  var body: some View {
    HStack {
      VStack(alignment: .leading){
        Text(title)
          .foregroundColor(Color.gray)
          .font(.subheadline)
        Text(subtitle)
          .font(.body)
      }
      Spacer()
    }
  }
}

struct ProfileHistoryView: View {
  var title: String
  var date: String
  
  var body: some View {
    HStack {
      Text(title)
      Spacer()
      Text(date)
    }
  }
}
