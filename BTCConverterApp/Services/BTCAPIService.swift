//
//  BTCAPIService.swift
//  BTCConverterApp
//
//  Created by Mark Ballereau on 28/10/2025.
//

import Foundation
import Combine

protocol BTCAPIServiceProtocol {
    func fetchBTCPrice() -> AnyPublisher<BTCPriceResponse, Error>
}

final class BTCAPIService: BTCAPIServiceProtocol {
    private let url = URL(string: "https://api.binance.com/api/v3/ticker/price?symbol=BTCEUR")!
    
    func fetchBTCPrice() -> AnyPublisher<BTCPriceResponse, Error> {
        return URLSession.shared.dataTaskPublisher(for: url)
            .map(\.data)
            .decode(type: BTCPriceResponse.self, decoder: JSONDecoder())
            .eraseToAnyPublisher()
    }
}
