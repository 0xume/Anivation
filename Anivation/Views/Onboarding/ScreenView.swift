//
//  ScreenView.swift
//  Anivation
//
//  Created by Andrew Ushakov on 9/27/22.
//

import SwiftUI

struct ScreenView: View {
    @AppStorage("memoryPage") var memoryPage = 1

    var image: String
    var title: String
    var detail: String
    var color: Color

    var body: some View {
        ZStack(alignment: .bottom) {
            color.ignoresSafeArea()

            VStack(spacing: 20) {
                HStack {
                    if memoryPage == 1 {
                        Text("おはようございます")
                            .font(.custom("American Typewriter", size: 31))
                    } else {
                        Button {
                            withAnimation(.easeInOut) {
                                memoryPage -= 1
                            }
                        } label: {
                            Image(systemName: "chevron.left")
                                .foregroundColor(.white)
                                .padding(.vertical, 10)
                                .padding(.horizontal)
                                .background(Color.black.opacity(0.4))
                                .cornerRadius(10)
                        }

                        Spacer()

                        Button {
                            withAnimation(.easeInOut) {
                                memoryPage = 5
                            }
                        } label: {
                            Text("Skip")
                                .fontWeight(.semibold)
                                .kerning(1.2)
                        }
                    }
                }
                .foregroundColor(.black)
                .padding()

                Spacer(minLength: 0)

                Image(image)
                    .resizable()
                    .aspectRatio(contentMode: .fit)
                    .clipShape(RoundedRectangle(cornerRadius: 30))

                Text(title)
                    .font(.title)
                    .fontWeight(.bold)
                    .foregroundColor(.black)
                    .padding(.top)

                Text(detail)
                    .fontWeight(.semibold)
                    .kerning(1.3)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal)

                Spacer(minLength: 0)

                Spacer(minLength: 120)

            }
        }
    }
}
