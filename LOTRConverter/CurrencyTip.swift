//
//  CurrencyTip.swift
//  LOTRConverter
//
//  Created by Olivier Sbg on 19/06/2026.
//

import TipKit

struct CurrencyTip: Tip {
    let title = Text("Change Currency")
    
    let message: Text? = Text("You can tap the left or right currency to change the selected currencies.")
    
    let image: Image? = Image(systemName: "hand.tap.fill")
}
