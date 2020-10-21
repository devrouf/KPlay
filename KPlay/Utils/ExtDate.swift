//
//  ExtDate.swift
//  KPlay
//
//  Created by Abdurrouf on 21/10/20.
//  Copyright © 2020 abdurrouf. All rights reserved.
//

import Foundation

extension Date {
  
  func toString(withFormat format: String = "dd MMM yyyy") -> String {
    let dateFormatter = DateFormatter()
    dateFormatter.dateFormat = format
    let str = dateFormatter.string(from: self)
    
    return str
  }
}
