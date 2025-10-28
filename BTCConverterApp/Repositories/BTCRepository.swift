//
//  BTCRepository.swift
//  BTCConverterApp
//
//  Created by Mark Ballereau on 28/10/2025.
//

import Foundation
import Combine

protocol BTCRepositoryProtocol {
    func fetchCurrentPrice() -> AnyPublisher<Double, Error>
}

final class BTCRepository: BTCRepositoryProtocol {
    let service: BTCAPIServiceProtocol
    
    init(service: BTCAPIServiceProtocol) {
        self.service = service
    }
    
    func fetchCurrentPrice() -> AnyPublisher<Double, Error> {
        return service.fetchBTCPrice()
            .map { Double($0.price) ?? 0 }
            .eraseToAnyPublisher()
    }
}
