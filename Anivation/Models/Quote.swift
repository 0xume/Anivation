//
//  Quote.swift
//  Anivation
//
//  Created by Andrew Ushakov on 11/4/21.
//

import SwiftUI

struct Quote: Codable, Hashable {
    var anime: String
    var character: String
    var quote: String

    static var `default` = Quote(anime: "", character: "", quote: "Loading...")
}
