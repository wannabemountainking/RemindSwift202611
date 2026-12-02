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
	
	/*
	 isOrdered가 뷰모델이 소유한 이유: isOrdered는 총수량이 1 이상이고 && 주문하기를 누르면(메인뷰 역할) 작동하는데 item의 quantity 변동은 메인뷰에서 감지하기 어려워서 뷰모델에서 설정함.
	 isOrdered의 값이 변동되는 시점:
		- 초기화: false로 시작
		- -, + 버튼 클릭시: 클로저가 작동되고 item의 quantity가 변동함 -> 여기서 isOrdered가 변동됨 (true로 바뀔 수 있다는 의미로 false를 설정)
	 해결 흐름:
		- -, + 버튼 클릭시(수량이 실제로 바뀐 경우): isOrdered = false로 해서 아직 주문상태 아님을 알림 -> true로 바뀔 가능성 높아짐 -> 주문하기를 누르면 totalQuantity가 0보다 큰 조건에서 true로 변경됨. -> 또 수량 변경 -> isOrdered 는 false로 변경 -> .... 반복
	 */
	var isOrdered: Bool = false
	
	/*
	 totalQuantity, totalPrice 개선 전: 저장 property + didSet조합으로 두 값을 업데이트했음
	 문제점:
		- 초기화 때에 didSet은 호출되지 않음
	 근본원인: 결과값을 cartItems와 별개로 저장해서 동기화가 필요했음
	 해결법: totalQuantity와 totalPrice를 계산 프로퍼티로 바꾸고 안에 cartItems가 있어서 cartItems가 변동되면 자동으로 두 값이 변동 반영됨
	 */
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
