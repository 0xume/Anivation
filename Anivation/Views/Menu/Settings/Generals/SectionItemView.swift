//
//  SectionView.swift
//  Anivation
//
//  Created by Andrew Ushakov on 9/27/22.
//

import SwiftUI

struct SectionItemView: View {
    let image: String
    let title: String

    var width: CGFloat = 35
    var height: CGFloat = 35

    var body: some View {
        HStack {
            Image(image)
                .resizable()
                .frame(width: width, height: height)

            Text(title)
                .padding(.leading, 10)
        }.padding(.leading, 10)
    }
}

struct SectionItemView_Previews: PreviewProvider {
    static var previews: some View {
        SectionItemView(image: "instagram", title: "Instagram")
    }
}
