//
//  ContentView.swift
//  Anivation
//
//  Created by Andrew Ushakov on 11/4/21.
//

import SwiftUI

struct ContentView: View {
    @AppStorage("memoryPage") var memoryPage = 1

    var body: some View {
        if memoryPage > 4 {
            QuoteView(dataService: QuotesDataService())
        } else {
            OnboardingScreen()
        }
    }
}

struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
    }
}
