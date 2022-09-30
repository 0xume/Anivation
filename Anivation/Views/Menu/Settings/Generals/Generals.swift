//
//  Generals.swift
//  Anivation
//
//  Created by Andrew Ushakov on 11/4/21.
//

import SwiftUI

struct Generals: View {
    var body: some View {
        List {
            Section {
                NavigationLink(destination: SiriShortcuts()) {
                    SectionItemView(image: "siri", title: "Shortcuts")
                }
            } header: {
                Text("Siri shortcuts")
            }

            Section {
                ShareLink(item: Texts.share.rawValue) {
                    SectionItemView(image: "share", title: "Share Anivation")
                }

                Link(destination: URL(string: URLs.support.rawValue)!) {
                    SectionItemView(image: "star", title: "Rate Anivation")
                }
            } header: {
                Text("Support me")
            }

            Section {
                Link(destination: URL(string: URLs.instagram.rawValue)!) {
                    SectionItemView(image: "instagram", title: "Instagram")
                }

                Link(destination: URL(string: URLs.twitter.rawValue)!) {
                    SectionItemView(image: "twitter", title: "Twitter", width: 35, height: 30)
                }
            } header: {
                Text("Follow me")
            }
        }
        .listStyle(.plain)
        .navigationBarTitle("Generals")
    }
}

struct Generals_Previews: PreviewProvider {
    static var previews: some View {
        Generals()
    }
}
