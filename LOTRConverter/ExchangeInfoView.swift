//
//  ExchangeInfo.swift
//  LOTRConverter
//
//  Created by Olivier Sbg on 12/06/2026.
//

import SwiftUI

struct ExchangeInfoView: View {
    @Environment(\.dismiss) var dismiss
    
    var body: some View {
        ZStack {
            Image(.parchment)
                .resizable()
                .ignoresSafeArea()
                .background(.brown)
            
            VStack {
                Text("Exchange Rates")
                    .font(.largeTitle)
                    .tracking(2)
                
                Text("Here at the Prancing Pony, we are happy to offer you a place where you can exchange all the known currencies in the entire world except one. We used to take Brandy Bucks, but after finding out that it was a person instead of a piece of paper, we realized it had no value to us.\n\nBelow is a simple guide to our currency exchange rates:")
                    .font(.title3)
                    .padding()
                
                ExchangeRateView(leftImage:.goldpiece, leftText:"1 Gold piece =",  rightImage:.goldpenny, rightText: "4 Gold pennies")
                
                ExchangeRateView(leftImage:.goldpenny, leftText:"1 Gold penny =",  rightImage:.silverpiece, rightText: "4 Silver pieces")
                
                ExchangeRateView(leftImage:.silverpiece, leftText:"1 Silver piece =",  rightImage:.silverpenny, rightText: "4 Silver pennies")
                
                ExchangeRateView(leftImage:.silverpenny, leftText:"1 Silver penny =",  rightImage:.copperpenny, rightText: "100 Copper pennies")

                Button("Done") {
                    dismiss()
                }
                .buttonStyle(.glassProminent)
                .tint(.brown.mix(with: .black, by: 0.2))
                .font(.title)
                .padding()
                .foregroundStyle(.white)
            }
            .foregroundStyle(.black) // for dark mode
        }
    }
}

#Preview {
    ExchangeInfoView()
}
