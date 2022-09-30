//
//  QuoteViewModel.swift
//  Anivation
//
//  Created by Andrew Ushakov on 9/27/22.
//

import SwiftUI
import CoreHaptics
import Combine

class QuoteViewModel: ObservableObject {
    @Published var past = [Quote]()
    @Published var favorite = [Quote]()

    @Published var quote = Quote.default
    @Published var isFavorite = false
    @Published var counter = 0

    @Published var wallpapers = ""
    @Published var font = ""

    var engine: CHHapticEngine?

    let dataService: DataServiceProtocol
    var cancellables = Set<AnyCancellable>()

    init(dataService: DataServiceProtocol) {
        self.dataService = dataService

        self.loadData()
        self.loadItem()

        self.prepareHaptics()
    }

    // Loading of our quote from a site
    func loadItem() {
        dataService.getData()
            .sink { completion in
                switch completion {
                case .finished:
                    break
                case .failure(let error):
                    print(error.localizedDescription)
                }
            } receiveValue: { quote in
                withAnimation {
                    self.quote = quote
                }
            }
            .store(in: &cancellables)
    }

    // Downloading wallpapers and quotes from PastQuotesView and FavoriteView
    func loadData() {
        self.past = UserDefaults.standard.loadQuotes(forKey: .past) ?? []
        self.favorite = UserDefaults.standard.loadQuotes(forKey: .favorite) ?? []
        self.wallpapers = UserDefaults.standard.loadString(forKey: .wallpapers) ?? "wallpaper1"
        self.font = UserDefaults.standard.loadString(forKey: .font) ?? "American Typewriter"
    }

    // Handle an item obtained as a result of a loadItem function
    func itemHandler() {
        if isFavorite {
            self.favorite.append(self.quote)
            UserDefaults.standard.setQuotes(favorite, forKey: .favorite)

            DispatchQueue.main.asyncAfter(deadline: .now() + 0.6) {
                withAnimation {
                    self.isFavorite = false
                }
            }
        }

        self.past.append(self.quote)
        UserDefaults.standard.setQuotes(past, forKey: .past)

        self.counter += 1
    }

    func prepareHaptics() {
        guard CHHapticEngine.capabilitiesForHardware().supportsHaptics else { return }

        do {
            self.engine = try CHHapticEngine()
            try engine?.start()
        } catch {
            print("There was an error creating the engine: \(error.localizedDescription)")
        }
    }

    func complexHaptics() {
        guard CHHapticEngine.capabilitiesForHardware().supportsHaptics else {
            return
        }

        var events = [CHHapticEvent]()

        let intensity = CHHapticEventParameter(parameterID: .hapticIntensity, value: 1)
        let sharpness = CHHapticEventParameter(parameterID: .hapticSharpness, value: 1)
        let event = CHHapticEvent(eventType: .hapticTransient, parameters: [intensity, sharpness], relativeTime: 0)

        events.append(event)

        do {
            let pattern = try CHHapticPattern(events: events, parameters: [])
            let player = try? engine?.makePlayer(with: pattern)

            try? player?.start(atTime: 0)
        } catch {
            print(error.localizedDescription)
        }
    }
}
