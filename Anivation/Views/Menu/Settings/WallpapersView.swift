//
//  FontView.swift
//  Anivation
//
//  Created by Andrew Ushakov on 11/4/21.
//

import SwiftUI

struct WallpapersView: View {
    @State private var showAlert = false

    var body: some View {
        ZStack {
            Color.green.opacity(0.2).ignoresSafeArea()

            VStack {
                Text("Wallpapers")
                    .font(.title)
                    .fontWeight(.bold)
                    .foregroundColor(.black)
                    .padding(.bottom)

                Text("You can change the background of Anivation here!")
                    .fontWeight(.semibold)
                    .kerning(1.3)
                    .multilineTextAlignment(.center)
                    .padding(.bottom, 30)

                Spacer()

                ScrollView(.horizontal, showsIndicators: false) {
                    HStack {
                        ForEach(1..<37) { item in
                            GeometryReader { geometry in
                                Image("wallpaper\(item)")
                                    .resizable()
                                    .clipShape(RoundedRectangle(cornerRadius: 20))
                                    .frame(width: 295, height: 450)
                                    .rotation3DEffect(Angle(
                                        degrees: Double(
                                            geometry.frame(in: .global).minX) / -20),
                                            axis: (x: 0, y: 10.0, z: 0)
                                    )
                                    .onTapGesture {
                                        self.wallpapersSaving(wallpapers: "wallpaper\(item)" )
                                        self.showAlert.toggle()
                                    }
                            }
                            .frame(width: 315, height: 485)
                            .alert(isPresented: $showAlert) {
                                 Alert(
                                    title: Text("Success!"),
                                    message: Text("You changed your wallpapers"),
                                    dismissButton: .default(Text("Got it!"))
                                )
                            }
                        }
                    }
                }.padding(.horizontal)
            }
        }
    }

    func wallpapersSaving(wallpapers: String) {
        UserDefaults.standard.setString(wallpapers, forKey: .wallpapers)
    }
}

struct WallpapersView_Previews: PreviewProvider {
    static var previews: some View {
        NavigationView {
            WallpapersView()
        }
    }
}
