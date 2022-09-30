//
//  AppIconView.swift
//  Anivation
//
//  Created by Andrew Ushakov on 11/4/21.
//

import SwiftUI

struct AppIconView: View {
    let images = [
        "Chocola from Nekopara",
        "Osamu Dazai from Bungou Stray Dogs",
        "Eren Yeager from Attack on Titan",
        "Gabriel from Gabriel Dropout",
        "Mirai Kuriyama from Beyond the Boundary",
        "Nukui Hayu from Dropout Idol Fruit Tart",
        "Kanna from Miss Kobayashi's Dragon Maid",
        "Kobayashi from Miss Kobayashi's Dragon Maid",
        "Mai Sakurajima from Rascal Does Not Dream of Bunny Girl Senpai",
        "Sato Mafuyu from Given", "Violet Evergarden from Violet Evergarden",
        "Kaede Azusagawa from Rascal Does Not Dream of Bunny Girl Senpai",
        "Hōtarō Oreki from Classic Literature Club",
        "Elaina from Wandering Witch: The Journey of Elaina",
        "Shoto Todoroki from My Hero Academia",
        "Sumi Sakurasawa from Rent a Girlfriend",
        "Zenitsu Agatsuma from Kimetsu no Yaiba",
        "Hinata Tachibana from Tokyo Revengers",
        "Mai Kawakami from Myriad Colors Phantom World"
    ]

    var body: some View {
        Form {
            ForEach(0..<images.count, id: \.self) { image in
                HStack(spacing: 20) {
                    Text(images[image])

                    Spacer()

                    Image(images[image])
                        .resizable()
                        .renderingMode(.original)
                        .frame(width: 50, height: 50, alignment: .leading)
                        .clipShape(RoundedRectangle(cornerRadius: 9))
                }.onTapGesture {
                    if UIApplication.shared.supportsAlternateIcons {
                        UIApplication.shared.setAlternateIconName("AppIcon-\(image)") { error in
                            if let error = error {
                                print(error)
                            } else {
                                print("Success!")
                                print(UIApplication.shared.alternateIconName!)
                            }
                        }
                    }
                }
            }
        }
        .navigationBarTitle("App Icon")
    }
}

struct AppIconView_Previews: PreviewProvider {
    static var previews: some View {
        AppIconView()
    }
}
