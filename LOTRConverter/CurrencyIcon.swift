//
//  CurrencyIcon.swift
//  LOTRConverter
//
//  Created by Olivier Sbg on 16/06/2026.
//


import SwiftUI

struct CurrencyIcon: View {
    let image: ImageResource
    let name: String
    
    var body: some View {
        ZStack(alignment: .bottom) {
            Image(image)
                .resizable()
                .scaledToFit()
                .padding(5)
            
            Text(name)
                .padding(3)
                .font(.footnote) // .caption
                .frame(maxWidth: .infinity)
                .background(.brown.opacity(0.8))
        }
        .padding(3)
        .frame(width: 100, height: 100)
        .background(.brown)
        .clipShape(.rect(cornerRadius: 25))
    }
}

#Preview {
    CurrencyIcon(image: .goldpiece, name: "Gold piece")
    CurrencyIcon(image: .goldpenny, name: "Gold Penny")
    CurrencyIcon(image: .copperpenny, name: "Copper Penny")
}
