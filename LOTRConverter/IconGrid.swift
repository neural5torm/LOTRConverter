//
//  IconGrid.swift
//  LOTRConverter
//
//  Created by Olivier Sbg on 18/06/2026.
//

import SwiftUI

struct IconGrid: View {
    @Binding var currency: Currency
    
    var body: some View {
        LazyVGrid(columns: [GridItem(), GridItem(), GridItem() ]) {
            ForEach(Currency.allCases) { currency in
                if currency == self.currency {
                    CurrencyIcon(image: currency.image, name: currency.name)
                        .shadow(color: .white, radius: 10)
                        .overlay {
                            RoundedRectangle(cornerRadius: 25)
                                .stroke(Color.white, lineWidth: 3)
                                .opacity(0.5)
                        }
                } else {
                    CurrencyIcon(image: currency.image, name: currency.name)
                        .onTapGesture {
                            self.currency = currency
                        }
                }
            }
        }
    }
}

#Preview {
    @Previewable @State var currency = Currency.silverPenny
    
    IconGrid(currency: $currency)
}
