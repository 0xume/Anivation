//
//  SiriShortcuts.swift
//  Anivation
//
//  Created by Andrew Ushakov on 11/4/21.
//

import SwiftUI
import SSSwiftUIGIFView

struct SiriShortcuts: View {
    let testIntent1 = GetAnimeQuoteIntent()

    var body: some View {
         VStack {
                Spacer(minLength: 0)

                SwiftUIGIFPlayerView(gifName: "kirino")
                    .frame(width: 400, height: 300)

                    Text("Siri Shortcuts")
                        .font(.title)
                        .fontWeight(.bold)
                        .foregroundColor(.black)
                        .padding()

                    Text("To add a new Siri shortcut you")
                        .fontWeight(.semibold)
                        .kerning(1.2)
                        .multilineTextAlignment(.center)

                    Text("just need to click the button!")
                        .fontWeight(.semibold)
                        .kerning(1.2)
                        .multilineTextAlignment(.center)
                        .padding(.bottom)

            IntentView()

                    Spacer(minLength: 0)

                    Spacer(minLength: 120)

        }.background(Color.purple.opacity(0.2).ignoresSafeArea())
    }
}

struct SiriShortcuts_Previews: PreviewProvider {
    static var previews: some View {
        SiriShortcuts()
    }
}
