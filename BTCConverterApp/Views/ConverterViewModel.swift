//
//  ConverterViewModel.swift
//  BTCConverterApp
//
//  Created by Mark Ballereau on 28/10/2025.
//

import Foundation
import Combine

final class ConverterViewModel: ObservableObject {
    @Published var convertMode: ConvertMode = .btcToEur
    @Published var entryPlaceHolder: String = "1"
    @Published var entry: Double? = nil
    @Published var result: Double?
    
    let btcRepository: BTCRepositoryProtocol
    
    init(btcRepository: BTCRepositoryProtocol) {
        self.btcRepository = btcRepository

        $entry
            .removeDuplicates()
            .debounce(for: .milliseconds(400), scheduler: DispatchQueue.main)
            .map { $0 ?? 1 }
            .flatMap { [unowned self] value in
                self.btcRepository.fetchCurrentPrice()
                    .map { [unowned self] rate in
                        switch self.convertMode {
                        case .btcToEur:
                            return value * rate
                        case .eurToBtc:
                            return value / rate
                        }
                    }
                    .replaceError(with: 0)
            }
            .receive(on: DispatchQueue.main)
            .assign(to: &$result)
    }
    
    var entryUnit: String {
        switch convertMode {
        case .btcToEur:
            return "BTC"
        case .eurToBtc:
            return "EUR"
        }
    }
    
    var resultUnit: String {
        switch convertMode {
        case .btcToEur:
            return "EUR"
        case .eurToBtc:
            return "BTC"
        }
    }
    
    public func toggleConvertMode() {
        switch convertMode {
        case .btcToEur:
            convertMode = .eurToBtc
        case .eurToBtc:
            convertMode = .btcToEur
        }
        
        entry = result
        result = nil
    }
}
