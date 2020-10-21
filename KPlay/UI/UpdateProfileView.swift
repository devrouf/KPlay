//
//  UpdateProfileView.swift
//  KPlay
//
//  Created by Abdurrouf on 22/10/20.
//  Copyright © 2020 abdurrouf. All rights reserved.
//

import SwiftUI

struct UpdateProfileView: View {
  @ObservedObject var profileData = ProfileData()
  
  var body: some View {
    NavigationView {
      Form {
        Section(header: Text("Name")) {
          TextField("Name", text: $profileData.name)
        }
        Section(header: Text("Email")) {
          TextField("Email", text: $profileData.email)
        }
        Section(header: Text("Phone")) {
          TextField("Phone", text: $profileData.phone)
        }
      }
      .navigationBarTitle(Text("Update Profile"), displayMode: .inline)
    }
  }
}

class ProfileData: ObservableObject {
  @Published var name: String {
    didSet {
      UserDefaults.standard.set(name, forKey: "profile_name")
    }
  }
  @Published var email: String {
    didSet {
      UserDefaults.standard.set(email, forKey: "profile_email")
    }
  }
  @Published var phone: String {
    didSet {
      UserDefaults.standard.set(phone, forKey: "profile_phone")
    }
  }
  
  init() {
    self.name = UserDefaults.standard.object(forKey: "profile_name") as? String ?? "Abdurrouf"
    self.email = UserDefaults.standard.object(forKey: "profile_email") as? String ?? "roufroufrouf@gmail.com"
    self.phone = UserDefaults.standard.object(forKey: "profile_phone") as? String ?? "0857 9022 3388"
  }
}
