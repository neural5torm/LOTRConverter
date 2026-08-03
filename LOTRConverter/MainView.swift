//
//  ContentView.swift
//  LOTRConverter
//
//  Created by Olivier Sbg on 02/06/2026.
//

import SwiftUI
import TipKit

struct MainView: View {
    @State var showingExchangeInfo = false
    
    @State var leftAmount: Double? = nil
    @State var leftCurrency: Currency = .silverPiece
    @FocusState var leftTyping
    @State var showingSelectLeftCurrency = false
    
    @State var rightAmount: Double? = nil
    @State var rightCurrency: Currency = .goldPiece
    @FocusState var rightTyping
    @State var showingSelectRightCurrency = false
    
    let currencyTip = CurrencyTip()
    let rightCurrencyTip = RightCurrencyTip()
    
    var body: some View {
        ZStack {
            // Background
            Image(.background)
                .resizable()
                .ignoresSafeArea()
                            
            // Top layer
            VStack {
                // Pony image
                Image(.prancingpony)
                    .resizable()
                    .scaledToFit()
                    .frame(height: 200)
                
                // Title
                Text("Currency Exchange")
                    .font(.largeTitle)
                    .foregroundStyle(.white)
                
                // Conversion
                HStack {
                    
                    // Left currency
                    VStack {
                        HStack {
                            Image(leftCurrency.image)
                                .resizable()
                                .scaledToFit()
                                .frame(height: 36)
                            
                            Text(leftCurrency.name)
                                .font(.headline)
                                .foregroundStyle(.white)
                        }
                        .padding(.bottom, -5)
                        .popoverTip(currencyTip, arrowEdge: .bottom)
                        .onTapGesture {
                            leftTyping = false
                            rightTyping = false
                            showingSelectLeftCurrency.toggle()
                            currencyTip.invalidate(reason: .actionPerformed)
                        }
                        
                        TextField("Amount", value: $leftAmount, format:.number.precision(.fractionLength(0...2)))
                            .keyboardType(.decimalPad)
                            .textFieldStyle(.roundedBorder)
                            .focused($leftTyping)
                    }
                    
                    // Equal symbol
                    Image(systemName: "equal")
                        .font(.largeTitle)
                        .foregroundStyle(.white)
                        .symbolEffect(.pulse)
                    
                    // Right currency
                    VStack {
                        HStack {
                            Text(rightCurrency.name)
                                .font(.headline)
                                .foregroundStyle(.white)
                            
                            Image(rightCurrency.image)
                                .resizable()
                                .scaledToFit()
                                .frame(height: 36)
                        }
                        .padding(.bottom, -5)
                        .popoverTip(rightCurrencyTip, arrowEdge: .bottom)
                        .onTapGesture {
                            leftTyping = false
                            rightTyping = false
                            showingSelectRightCurrency.toggle()
                            rightCurrencyTip.invalidate(reason: .actionPerformed)

                        }
                        
                        TextField("Amount", value: $rightAmount, format:.number.precision(.fractionLength(0...2)))
                            .keyboardType(.decimalPad)
                            .textFieldStyle(.roundedBorder)
                            .multilineTextAlignment(.trailing)
                            .focused($rightTyping)
                    }
                }
                .padding(20)
                .background(.black.opacity(0.5))
                .clipShape(.capsule)
                
                Spacer()
                
                // Info button
                HStack {
                    Spacer()
                    
                    Button {
                        showingExchangeInfo.toggle()
                    } label: {
                        Image(systemName: "info.circle.fill")
                            .font(.largeTitle)
                            .foregroundStyle(.white)
                    }
                    .padding(.trailing)
                }
            }
        }
        .task {
            try? Tips.configure()
        }
        .onTapGesture {
            leftTyping = false
            rightTyping = false
        }
        .onChange(of: leftAmount) {
            if leftTyping {
                rightAmount = leftCurrency.convert(leftAmount, to: rightCurrency)
            }
        }
        .onChange(of: leftCurrency) {
            leftAmount = rightCurrency.convert(rightAmount, to: leftCurrency)
        }
        .onChange(of: rightAmount) {
            if rightTyping {
                leftAmount = rightCurrency.convert(rightAmount, to: leftCurrency)
            }
        }
        .onChange(of: rightCurrency) {
            rightAmount = leftCurrency.convert(leftAmount, to: rightCurrency)
        }
        .sheet(isPresented: $showingExchangeInfo) {
            ExchangeInfoView()
        }
        .sheet(isPresented: $showingSelectLeftCurrency) {
            SelectCurrencyView(currency: $leftCurrency, invite: "Select the currency you are starting with:")
        }
        .sheet(isPresented: $showingSelectRightCurrency) {
            SelectCurrencyView(currency: $rightCurrency, invite: "Select the currency you are converting to:")
        }
    }
}

#Preview {
    MainView()
}
