//
//  ContentView.swift
//  BTCConverterApp
//
//  Created by Mark Ballereau on 28/10/2025.
//

import SwiftUI

struct ConverterView: View {
    @StateObject var converter: ConverterViewModel
    @FocusState private var entryIsFocused: Bool
    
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
        .onTapGesture {
            guard entryIsFocused else { return }
            entryIsFocused = false
        }
    }
    
    var entryView: some View {
        VStack {
            Spacer()
            
            TextField(converter.entryPlaceHolder, value: $converter.entry, format: .number)
                .keyboardType(.decimalPad)
                .font(.system(size: 100, weight: .heavy))
                .lineLimit(1)
                .minimumScaleFactor(0.1)
                .multilineTextAlignment(.center)
                .focused($entryIsFocused)
            
            Spacer()
            
            ZStack {
                HStack {
                    Button("", systemImage: "arrow.up.arrow.down") {
                        converter.toggleConvertMode()
                    }
                    .font(.title)
                    
                    Spacer()
                    
                    Button("", systemImage: "1.circle") {
                        converter.entry = nil
                    }
                    .font(.title)
                }
                
                Text(converter.entryUnit)
                    .font(.system(size: 30, weight: .light))
            }
        }
    }
    
    var resultView: some View {
        VStack {
            Text(converter.resultUnit)
                .font(.system(size: 30, weight: .light))
            
            Spacer()
            
            if let result = converter.result {
                Text(result, format: .number)
                    .font(.system(size: 100, weight: .heavy))
                    .lineLimit(1)
                    .minimumScaleFactor(0.1)
            } else {
                ProgressView()
            }
            
            Spacer()
        }
    }
}

#Preview {
    let service = BTCAPIService()
    let repository = BTCRepository(service: service)
    let viewModel = ConverterViewModel(btcRepository: repository)
    
    ConverterView(converter: viewModel)
}
