//
//  PreviewView.swift
//  Anivation
//
//  Created by Andrew Ushakov on 11/4/21.
//

import SwiftUI
import SSSwiftUIGIFView

struct OnboardingScreen: View {
    @AppStorage("memoryPage") var memoryPage = 1

    var body: some View {
        ZStack(alignment: .bottom) {
            VStack {
                if memoryPage == 1 {
                    ScreenView(
                        image: "Deku",
                        title: "Be as strong as Deku",
                        detail: Texts.onboardDetails1.rawValue,
                        color: .yellow.opacity(0.4)
                    )
                } else if memoryPage == 2 {
                    ScreenView(
                        image: "Nayuta",
                        title: "How to use this app",
                        detail: Texts.onboardDetails2.rawValue,
                        color: .blue.opacity(0.2)
                    )
                } else if memoryPage == 3 {
                    ScreenView(
                        image: "Karyl",
                        title: "Coffee and WiFi",
                        detail: Texts.onboardDetails3.rawValue,
                        color: .green.opacity(0.4)
                    )
                } else if memoryPage == 4 {
                    ScreenView(
                        image: "Mai",
                        title: "And finally...",
                        detail: Texts.onboardDetails4.rawValue,
                        color: .red.opacity(0.4)
                    )
                }
            }

            Button {
                withAnimation {
                    memoryPage += 1
                }
            } label: {
                Image(systemName: "chevron.right")
                .font(.title2)
                .foregroundColor(.black)
                .frame(width: 60, height: 60)
                .background(Color.white)
                .clipShape(Circle())
                .overlay(
                    ZStack {
                         Circle()
                            .stroke(Color.black.opacity(0.04), lineWidth: 4)

                        Circle()
                            .trim(from: 0, to: CGFloat(memoryPage) / CGFloat(4))
                            .stroke(Color.white, lineWidth: 4)
                            .rotationEffect(.init(degrees: -90))
                    }.padding(-15)
                )
            }
            .padding(30)
        }
    }
}

struct OnboardingScreen_Previews: PreviewProvider {
    static var previews: some View {
        OnboardingScreen()
    }
}
