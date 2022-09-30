//
//  SavedQuotesView.swift
//  Anivation
//
//  Created by Andrew Ushakov on 9/27/22.
//

import Foundation

class SavedQuotesViewModel: ObservableObject {
    @Published var quotes = [Quote]()

    var quoteType: QuoteType

    var title: String {
        switch quoteType {
        case .past:
            return "Past Quotes"
        case .favorite:
            return "Favorites"
        }
    }

    init(quoteType: QuoteType) {
        self.quoteType = quoteType

        loadQuotes()
    }

    func loadQuotes() {
        switch quoteType {
        case .past:
            quotes = UserDefaults.standard.loadQuotes(forKey: .past) ?? []
        case .favorite:
            quotes = UserDefaults.standard.loadQuotes(forKey: .favorite) ?? []
        }
    }

    func delete(at offsets: IndexSet) {
        quotes.remove(atOffsets: offsets)
        UserDefaults.standard.setQuotes(quotes, forKey: quoteType)
    }

    func removeAllQuotes() {
        quotes = []
        UserDefaults.standard.setQuotes([], forKey: quoteType)
    }
}
