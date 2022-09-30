//
//  IntentViewController.swift
//  Shortcuts
//
//  Created by Andrew Ushakov on 9/29/22.
//

import UIKit
import IntentsUI

class IntentController: UIViewController {

    override func viewDidLoad() {
        super.viewDidLoad()

        let button = INUIAddVoiceShortcutButton(style: .white)
        button.translatesAutoresizingMaskIntoConstraints = false
        button.addTarget(self, action: #selector(addToSiri), for: .touchUpInside)

        view.addSubview(button)
        view.centerXAnchor.constraint(equalTo: button.centerXAnchor).isActive = true
        view.centerYAnchor.constraint(equalTo: button.centerYAnchor).isActive = true
    }

    @objc func addToSiri() {
        let intent = GetAnimeQuoteIntent()
        let suggentedPhrase = "Give me an anime quote"
        intent.suggestedInvocationPhrase = suggentedPhrase

        if let shortcut = INShortcut(intent: intent) {
            let viewController = INUIAddVoiceShortcutViewController(shortcut: shortcut)
            viewController.modalPresentationStyle = .formSheet
            viewController.delegate = self

            present(viewController, animated: true, completion: nil)
        }
    }
}
