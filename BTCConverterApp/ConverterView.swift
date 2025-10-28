//
//  ContentView.swift
//  BTCConverterApp
//
//  Created by Mark Ballereau on 28/10/2025.
//

import SwiftUI

enum ConvertMode {
    case btcToEur
    case eurToBtc
}

struct ConverterView: View {
    @State var entryPlaceHolder: String = "1"
    @State var entry: Double? = nil
    @State var result: Double?
    @State var convertMode: ConvertMode = .btcToEur
    
    var body: some View {
        VStack {
            entryView
            .frame(maxHeight: .infinity)
            Divider()
            resultView
            .frame(maxHeight: .infinity)
        }
        .frame(maxHeight: .infinity)
        .padding()
    }
    
    var entryView: some View {
        VStack {
            Spacer()
            
            TextField(entryPlaceHolder, value: $entry, format: .number)
                .keyboardType(.decimalPad)
                .font(.system(size: 150, weight: .heavy))
                .minimumScaleFactor(0.1)
                .multilineTextAlignment(.center)
            
            Spacer()
            
            Text(convertMode == .btcToEur ? "BTC" : "EUR")
                .font(.system(size: 30, weight: .light))
        }
    }
    
    var resultView: some View {
        VStack {
            Text(convertMode == .btcToEur ? "EUR" : "BTC")
                .font(.system(size: 30, weight: .light))
            
            Spacer()
            
            if let result {
                Text(result, format: .number)
                    .font(.system(size: 150, weight: .heavy))
                    .minimumScaleFactor(0.1)
            } else {
                ProgressView()
            }
            
            Spacer()
        }
    }
}

#Preview {
    ConverterView()
}
