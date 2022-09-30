//
//  GetAnimeQuote.swift
//  Shortcuts
//
//  Created by Andrew Ushakov on 10/28/21.
//

import Foundation
import Combine
import Intents

class GetAnimeQuoteIntentHandler: NSObject, GetAnimeQuoteIntentHandling {
    var quote = Quote.default

    let dataService: DataServiceProtocol
    var cancellables = Set<AnyCancellable>()

    init(dataService: DataServiceProtocol) {
        self.dataService = dataService
    }

    func loadData() {
        dataService.getData()
            .sink { completion in
                switch completion {
                case .finished:
                    break
                case .failure(let error):
                    print(error.localizedDescription)
                }
            } receiveValue: { quote in
                self.quote = quote
            }
            .store(in: &cancellables)
    }

    func handle(intent: GetAnimeQuoteIntent, completion: @escaping (GetAnimeQuoteIntentResponse) -> Void) {
        self.loadData()

        DispatchQueue.global().asyncAfter(deadline: .now() + 2) { [self] in
            completion(
                GetAnimeQuoteIntentResponse.success(
                    result: "\(quote.quote) by \(quote.character) from \(quote.anime)"
                )
            )
        }
    }

}
