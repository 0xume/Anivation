//
//  QuoteView.swift
//  Anivation
//
//  Created by Andrew Ushakov on 11/4/21.
//

import SwiftUI
import CoreHaptics
import Network

struct QuoteView: View {
    @EnvironmentObject var network: NetworkMonitor
    @StateObject private var viewModel: QuoteViewModel

    @State private var showingGenerals = false

    init(dataService: DataServiceProtocol) {
        _viewModel = StateObject(wrappedValue: QuoteViewModel(dataService: dataService))
    }

    var body: some View {
        ZStack {
            Image(viewModel.wallpapers)
                .resizable()
                .overlay(.black.opacity(0.5))
                .edgesIgnoringSafeArea(.all)

            VStack {
                Button {
                    self.showingGenerals = true
                } label: {
                    Image(systemName: "person.crop.circle")
                        .font(.largeTitle)
                        .foregroundColor(.white)
                }.offset(x: 160)

                Spacer()

                VStack {
                    if !network.isActive {
                        Text(Texts.wifiError.rawValue)
                    } else if viewModel.counter > 100 {
                        Text(Texts.quoteLimit.rawValue)
                    } else {
                        Text(viewModel.quote.quote)
                            .padding()
                        Text("\(viewModel.quote.character) - \(viewModel.quote.anime)")
                    }
                }
                .foregroundColor(.white)
                .font(.custom(viewModel.font, size: 22))
                .multilineTextAlignment(.center)
                .onTapGesture {
                    viewModel.itemHandler()

                    withAnimation {
                        viewModel.loadItem()
                    }
                }

                Spacer()

                HStack {
                    ShareLink(item:
                        "\(viewModel.quote.quote) \n—— \(viewModel.quote.character) —— \nfrom \(viewModel.quote.anime)"
                    ) {
                        Image(systemName: "square.and.arrow.up")
                            .font(.largeTitle)
                            .padding([.leading, .bottom], 80)
                    }

                    Spacer()

                    Button {
                        viewModel.isFavorite.toggle()
                        viewModel.complexHaptics()
                    } label: {
                        Image(systemName: viewModel.isFavorite ? "suit.heart.fill": "suit.heart")
                            .font(.largeTitle)
                            .padding([.trailing, .bottom], 80)
                        }
                    }
                    .foregroundColor(.white)
                }
                .disabled(network.isActive == false || viewModel.counter > 100)
        }
        .sheet(isPresented: $showingGenerals, onDismiss: viewModel.loadData) {
            Menu()
        }
    }
}

struct QuoteView_Previews: PreviewProvider {
    static var previews: some View {
        QuoteView(dataService: QuotesDataService())
    }
}
