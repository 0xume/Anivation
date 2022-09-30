//
//  SharedQuotes.swift
//  Anivation
//
//  Created by Andrew Ushakov on 9/27/22.
//

import SwiftUI
import Combine

class QuotesDataService: DataServiceProtocol {
    let url = URL(string: "https://animechan.vercel.app/api/random")!

    func getData() -> AnyPublisher<Quote, Error> {
        URLSession.shared.dataTaskPublisher(for: url)
            .retry(1)
            .map(\.data)
            .decode(type: Quote.self, decoder: JSONDecoder())
            .receive(on: DispatchQueue.main)
            .eraseToAnyPublisher()
    }
}
