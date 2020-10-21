//
//  ExtString.swift
//  KPlay
//
//  Created by Abdurrouf on 21/10/20.
//  Copyright © 2020 abdurrouf. All rights reserved.
//

import Foundation

extension String {
  
  func toDate(withFormat format: String = "yyyy-MM-dd")-> Date?{
    let dateFormatter = DateFormatter()
    dateFormatter.dateFormat = format
    let date = dateFormatter.date(from: self)
    
    return date
    
  }
}
