//
//  CurrencyTip.swift
//  LOTRConverter
//
//  Created by Olivier Sbg on 19/06/2026.
//

import TipKit

struct CurrencyTip: Tip {
    let title = Text("Change Currency")
    
    let message: Text? = Text("You can tap the left and right currencies to change them.")
    
    let image: Image? = Image(systemName: "hand.tap.fill")
}

struct RightCurrencyTip: Tip {
    let title = Text("Change Currency")
    
    let message: Text? = Text("You can tap the right currency to change it, too.")
    
    let image: Image? = Image(systemName: "hand.tap.fill")
}
