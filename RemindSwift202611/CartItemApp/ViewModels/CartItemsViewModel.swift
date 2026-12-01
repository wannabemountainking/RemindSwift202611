//
//  CartItemsViewModel.swift
//  RemindSwift202611
//
//  Created by YoonieMac on 11/28/26.
//

import Foundation
import Observation


@Observable
final class CartItemsViewModel {
	
	var cartItems: [CartItem] = [
		CartItem(name: "사과", quantity: Decimal(0), unitPrice: Decimal(1500)),
		CartItem(name: "우유", quantity: Decimal(0), unitPrice: Decimal(2500)),
		CartItem(name: "빵", quantity: Decimal(0), unitPrice: Decimal(3000))
	]
	
	var isOrdered: Bool = false
	
	var totalQuantity: Decimal {
		return cartItems.reduce(Decimal(0)) { $0 + $1.quantity }
	}
	
	var totalPrice: Decimal {
		cartItems.reduce(Decimal(0)) { $0 + $1.subtotal }
	}
    
	func quantityChangeInCart(operation: BasicOperation, itemID: UUID) {
		guard let currentItemIndex = cartItems.firstIndex(where: { $0.id == itemID }) else {return}
		switch operation {
		case .add:
			if cartItems[currentItemIndex].quantity < 9 {
				cartItems[currentItemIndex].quantity += 1
				isOrdered = false
			}
		case .subtract:
			if cartItems[currentItemIndex].quantity > 0 {
				cartItems[currentItemIndex].quantity -= 1
				isOrdered = false
			}
		}
		
	}
	
	func order() {
		isOrdered = totalQuantity > 0
	}
    
}
