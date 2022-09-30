//
//  Settings.swift
//  Anivation
//
//  Created by Andrew Ushakov on 11/4/21.
//

import SwiftUI

struct Menu: View {
    @Environment(\.dismiss) var dismiss

    var body: some View {
        NavigationView {
            List {
                Section {
                    NavigationLink(destination: Generals()) {
                        SectionItemView(image: "cog", title: "Generals")
                    }

                    NavigationLink(destination: AppIconView()) {
                        SectionItemView(image: "lucoa", title: "App Icons")
                    }

                    NavigationLink(destination: WallpapersView()) {
                        SectionItemView(image: "background", title: "Wallpapers")
                    }

                    NavigationLink(destination: FontView()) {
                       SectionItemView(image: "font", title: "Fonts")
                    }
                } header: {
                    Text("Settings")
                }

                Section {
                    NavigationLink(destination: SavedQuotesView(quoteType: .favorite)) {
                        SectionItemView(image: "heart", title: "Favorites", height: 32)
                    }

                    NavigationLink(destination: SavedQuotesView(quoteType: .past)) {
                        SectionItemView(image: "clock", title: "Past Quotes")
                    }
                } header: {
                    Text("Quotes")
                }
            }
            .listStyle(.plain)
            .navigationBarTitle("Anivation")
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button {
                        dismiss()
                    } label: {
                        Text("Cancel")
                            .foregroundColor(Color(.label))
                    }
                }
            }
        }
    }
}
