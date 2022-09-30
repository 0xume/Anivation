//
//  Favorite.swift
//  Anivation
//
//  Created by Andrew Ushakov on 11/4/21.
//

import SwiftUI

struct SavedQuotesView: View {
    @StateObject var viewModel: SavedQuotesViewModel

    init(quoteType: QuoteType) {
        let viewModel = SavedQuotesViewModel(quoteType: quoteType)
        _viewModel = StateObject(wrappedValue: viewModel)
    }

    var body: some View {
        List {
            ForEach(viewModel.quotes, id: \.self) { quote in
                Section {
                    VStack(alignment: .leading) {
                        Text(quote.quote)
                            .padding(.bottom)
                        Text("\(quote.character)")
                            .fontWeight(.bold)
                        + Text("  from  ")
                            .fontWeight(.light)
                        + Text(quote.anime)
                            .fontWeight(.bold)
                    }
                }
            }.onDelete(perform: viewModel.delete)
        }
        .navigationTitle(viewModel.title)
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .navigationBarTrailing) {
                Button {
                    viewModel.removeAllQuotes()
                } label: {
                    Text("Clean")
                }
            }
        }
    }
}

struct SavedQuotesView_Previews: PreviewProvider {
    static var previews: some View {
        SavedQuotesView(quoteType: .past)
    }
}
