//
//  CurrencyEnum.swift
//  LOTRConverter
//
//  Created by Olivier Sbg on 18/06/2026.
//

import SwiftUI

enum Currency: Double, CaseIterable, Identifiable {
    case copperPenny = 6_400.0
    case silverPenny = 64.0
    case silverPiece = 16.0
    case goldPenny = 4.0
    case goldPiece = 1.0
    
    var id: Currency { self }
    
    var image: ImageResource {
        switch self {
        case .copperPenny: .copperpenny
        case .silverPenny: .silverpenny
        case .silverPiece: .silverpiece
        case .goldPenny: .goldpenny
        case .goldPiece: .goldpiece
        }
    }
    
    var name: String {
        switch self {
        case .copperPenny: "Copper penny"
        case .silverPenny: "Silver penny"
        case .silverPiece: "Silver piece"
        case .goldPenny: "Gold penny"
        case .goldPiece: "Gold piece"
        }
    }
    
    func convert(_ amount: Double?, to currency: Currency) -> Double? {
        if amount == nil {
            return nil
        }
        let convertedAmount = amount! * (currency.rawValue / self.rawValue)
        return convertedAmount
    }
}
