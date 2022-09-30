//
//  DataServiceProtocol.swift
//  Anivation
//
//  Created by Andrew Ushakov on 9/27/22.
//

import SwiftUI
import Combine

protocol DataServiceProtocol {
    func getData() -> AnyPublisher<Quote, Error>
}
