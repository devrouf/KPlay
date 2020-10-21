//
//  GameEntity+CoreDataProperties.swift
//  KPlay
//
//  Created by Abdurrouf on 20/10/20.
//  Copyright © 2020 abdurrouf. All rights reserved.
//
//

import Foundation
import CoreData


extension GameEntity {

    @nonobjc public class func fetchRequest() -> NSFetchRequest<GameEntity> {
        return NSFetchRequest<GameEntity>(entityName: "GameEntity")
    }

    @NSManaged public var id: Int32
    @NSManaged public var name: String?
    @NSManaged public var rating: Double
    @NSManaged public var releaseDate: String?
    @NSManaged public var backgroundImage: String?
    @NSManaged public var genres: String?

}
