//
//  IntentHandler.swift
//  Shortcuts
//
//  Created by Andrew Ushakov on 11/4/21.
//

import Intents

// As an example, this class is set up to handle Message intents.
// You will want to replace this or add other intents as appropriate.
// The intents you wish to handle must be declared in the extension's Info.plist.

// You can test your example integration by saying things to Siri like:
// "Send a message using <myApp>"
// "<myApp> John saying hello"
// "Search for messages in <myApp>"

class IntentHandler: INExtension {
    override func handler(for intent: INIntent) -> Any {
        switch intent {
        case is GetAnimeQuoteIntent:
            return GetAnimeQuoteIntentHandler(dataService: QuotesDataService())
        default:
            fatalError("No handler for this intent")
        }
    }
}
