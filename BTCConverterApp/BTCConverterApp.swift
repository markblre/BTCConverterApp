//
//  BTCConverterApp.swift
//  BTCConverterApp
//
//  Created by Mark Ballereau on 28/10/2025.
//

import SwiftUI

@main
struct BTCConverterApp: App {
    var body: some Scene {
        WindowGroup {
            let service = BTCAPIService()
            let repository = BTCRepository(service: service)
            let viewModel = ConverterViewModel(btcRepository: repository)
            
            ConverterView(converter: viewModel)
        }
    }
}
