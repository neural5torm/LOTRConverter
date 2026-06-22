//
//  SelectCurrency.swift
//  LOTRConverter
//
//  Created by Olivier Sbg on 16/06/2026.
//

import SwiftUI

struct SelectCurrencyView: View {
    @Binding var currency: Currency
    let invite: String
    
    @Environment(\.dismiss) var dismiss
    
    var body: some View {
        ZStack {
            Image(.parchment)
                .resizable()
                .ignoresSafeArea()
                .background(.brown)
            
            VStack {
                Text(invite)
                    .fontWeight(.bold)

                IconGrid(currency: $currency)
                
                Button("Done") {
                    dismiss()
                }
                .buttonStyle(.glassProminent)
                .tint(.brown.mix(with: .black, by: 0.2))
                .font(.title)
                .padding(30)
                .foregroundStyle(.white)
            }
            .padding()
            .multilineTextAlignment(.center)
            .foregroundStyle(.black) // for dark mode
        }
    }
}

#Preview {
    @Previewable @State var currency = Currency.copperPenny
    
    SelectCurrencyView(currency: $currency, invite: "Select the currency you are starting with:")
}
