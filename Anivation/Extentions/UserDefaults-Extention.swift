//
//  UserDefaults-Extention.swift
//  Anivation
//
//  Created by Andrew Ushakov on 9/27/22.
//

import SwiftUI

extension UserDefaults {

    func setString(_ value: String, forKey key: CustomType) {
        UserDefaults.standard.set(value, forKey: key.rawValue)
    }

    func loadString(forKey key: CustomType) -> String? {
        UserDefaults.standard.object(forKey: key.rawValue) as? String
    }

    func setQuotes(_ quotes: [Quote], forKey key: QuoteType) {
        let encoder = JSONEncoder()

        let data = try? encoder.encode(quotes)
        UserDefaults.standard.set(data, forKey: key.rawValue)
    }

    func loadQuotes(forKey key: QuoteType) -> [Quote]? {
        let decoder = JSONDecoder()

        let data = UserDefaults.standard.object(forKey: key.rawValue) as? Data

        let quotes = try? decoder.decode([Quote].self, from: data ?? Data())
        return quotes
    }
}
