//
//  ProfileView.swift
//  KPlay
//
//  Created by Abdurrouf on 19/10/20.
//  Copyright © 2020 abdurrouf. All rights reserved.
//

import SwiftUI

struct ProfileView: View {
  @ObservedObject var profileData = ProfileData()

  var body: some View {
    VStack {
      VStack {
        Image("omroup")
          .resizable()
          .frame(width: 200.0, height: 200.0)
          .clipShape(Circle())
        Text(profileData.name)
          .font(.title)
      }
      Spacer()
        .frame(height: 16)
      ProfileItemView(title: "Email", subtitle: profileData.email)
      Spacer()
        .frame(height: 10)
      ProfileItemView(title: "No Telp", subtitle: profileData.phone)
      Spacer()
        .frame(height: 24)
      VStack {
        Text("History")
          .foregroundColor(Color.gray)
          .font(.headline)
        List {
          ProfileHistoryView(title: "Submission 1", date: "20 Okt 2020")
          ProfileHistoryView(title: "Resubmit 1", date: "21 Okt 2020")
          ProfileHistoryView(title: "Submission 2", date: "22 Okt 2020")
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
