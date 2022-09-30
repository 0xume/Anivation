//
//  IntentView.swift
//  Anivation
//
//  Created by Andrew Ushakov on 4/8/22.
//

import SwiftUI
import IntentsUI

struct IntentView: UIViewControllerRepresentable {
    typealias UIViewControllerType = IntentController

    func makeUIViewController(
        context: UIViewControllerRepresentableContext<IntentView>
    ) -> IntentController {
        return IntentController()
    }

    func updateUIViewController(
        _ uiViewController: IntentController,
        context: UIViewControllerRepresentableContext<IntentView>
    ) {
        // more code to come
    }

}
