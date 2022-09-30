//
//  FontView.swift
//  Anivation
//
//  Created by Andrew Ushakov on 4/8/22.
//

import SwiftUI

struct FontView: View {
    @Environment(\.colorScheme) var colorScheme
    @State private var showAlert = false

    let fonts = [
        "American Typewriter",
        "DancingScript-Bold",
        "FredokaOne-Regular",
        "AbrilFatface-Regular",
        "PTSerif-Regular",
        "PatrickHand-Regular",
        "TitilliumWeb-Bold",
        "Anton",
        "Pacifico"
    ]

    var body: some View {
        ZStack {
            Color.indigo.opacity(0.2).ignoresSafeArea()

            VStack {
                Text("Fonts")
                    .font(.title)
                    .fontWeight(.bold)
                    .foregroundColor(.black)
                    .padding(.bottom)

                Text("You can change Anivation's font here!")
                    .fontWeight(.semibold)
                    .kerning(1.3)
                    .multilineTextAlignment(.center)
                    .padding(.bottom, 30)

                Spacer()

                ScrollView(.horizontal, showsIndicators: false) {
                    HStack {
                        ForEach(fonts, id: \.self) { font in
                            GeometryReader { geometry in
                                ZStack {
                                    RoundedRectangle(cornerRadius: 20)
                                        .frame(width: 300, height: 300)
                                        .foregroundColor(colorScheme == .dark ? .black : .white)

                                    Text("Anivation is the best anime quotes app!")
                                        .padding(.horizontal)
                                        .font(.custom(font, size: 25, relativeTo: .body))
                                }.rotation3DEffect(
                                    Angle(
                                        degrees: Double(geometry.frame(in: .global).minX) / -20),
                                    axis: (x: 0, y: 10.0, z: 0)
                                )
                                .onTapGesture {
                                    self.fontSaving(font: font)
                                    self.showAlert.toggle()
                                }
                            }.frame(width: 315, height: 485)
                               .alert(isPresented: $showAlert) {
                                    Alert(
                                       title: Text("Success!"),
                                       message: Text("You changed your font"),
                                       dismissButton: .default(Text("Got it!"))
                                   )
                            }
                        }
                    }
                }.padding(.horizontal)
            }
        }
    }

    func fontSaving(font: String) {
        UserDefaults.standard.setString(font, forKey: .font)
    }
}

struct FontView_Previews: PreviewProvider {
    static var previews: some View {
        FontView()
    }
}
