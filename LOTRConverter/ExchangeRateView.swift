//
//  ExchangeRate.swift
//  LOTRConverter
//
//  Created by Olivier Sbg on 12/06/2026.
//

import SwiftUI

struct ExchangeRateView: View {
    let leftImage: ImageResource
    let leftText: String
    
    let rightImage: ImageResource
    let rightText: String
    
    var body: some View {
        HStack {
            Image(leftImage)
                .resizable()
                .scaledToFit()
                .frame(height: 36)
            
            Text(leftText)
            
            Image(rightImage)
                .resizable()
                .scaledToFit()
                .frame(height: 36)
            
            Text(rightText)
        }
    }
}

#Preview {
    ExchangeRateView(leftImage:.goldpiece, leftText: "1 Gold piece =", rightImage:.goldpenny, rightText: "4 Gold pennies")
}
