//
//  ContentView.swift
//  RemindSwift202611
//
//  Created by YoonieMac on 11/26/26.
//

import SwiftUI

struct CartItemsView: View {
	
	@State private var cartVM: CartItemsViewModel = .init()
	@State private var currentItem: CartItem?
	
	var body: some View {
		ZStack {
			Color.green.opacity(0.3).ignoresSafeArea()
			
			VStack(spacing: 50) {
                
				VStack(alignment: .center) {
					Text("장바구니")
						.font(.largeTitle)
						.fontWeight(.heavy)
				}
				
				Divider()
				
				HStack {
					HStack(spacing: 10) {
						Text("총 수량")
						Text(String(describing: cartVM.totalQuantity.formatted()))
						Text("개")
						Text("/")
						Text("합계")
						Text(String(describing:cartVM.totalPrice.formatted()))
						Text("원")
					}
				}
                
				Divider()
                
				VStack(alignment: .leading, spacing: 30) {
					ForEach(cartVM.cartItems) { item in
						HStack {
							if currentItem?.id == item.id {
								Text("►")
							} else {
								Text("  ")
							}
							
							ItemView(
								item: item,
								isAdding: { itemID in
									cartVM.quantityChangeInCart(operation: .add, itemID: itemID)
								},
								isSubtracting: { itemID in
									cartVM.quantityChangeInCart(operation: .subtract, itemID: itemID)
								}
							)
							.background(currentItem?.id == item.id ? Color.green.opacity(0.32) : Color.clear)
							// 같은 상태를 두개의 변수에 담아서 처리하지 말고 하나의 상태로 처리하자
							.onTapGesture { // 같은 아이템을 다시 탭하면 선택 해재 다른 아이템을 탭하면 그 아이템이 currentItem으로 담게되는 코드
								currentItem = (currentItem?.id == item.id) ? nil : item
							}
						}

					}
				}
                
				Divider()
                
				HStack {
					HStack(spacing: 20) {
						Text("선택 :   ")
						Text("\(currentItem?.name ?? "없음")")
					}
                    
					Spacer()
                    
					Button("선택 해제") {
						currentItem = nil
					}
					.disabled(currentItem == nil)
					
				}
				VStack(alignment: .center, spacing: 30) {
					
					// 같은 상태를 두개의 변수에 담아서 처리하지 말고 하나의 상태로 처리하자
					Button("주문하기") {
						cartVM.order()
					}
					.disabled(cartVM.totalQuantity == Decimal(0))
					
					if cartVM.isOrdered {
						Text("주문이 완료되었습니다")
					}
				}
			}
            .padding(.horizontal, 40)
		}
	}
}

struct ItemView: View {
	var item: CartItem
	
	/*
	 서브뷰에서 데이터를 메인뷰에 반영하기 위해 클로저를 만들어야 함 이 통로로 데이터가 자유롭
	 
	 */
	var isAdding: (UUID) -> Void
	var isSubtracting: (UUID) -> Void
	
	var body: some View {
		HStack {
			Text(item.name)
			Text("  (\(item.unitPrice.formatted())원)")
			Spacer()
			HStack(spacing: 20) {
				Button("➖") {
					isSubtracting(item.id)
				}
				Text(String(describing: item.quantity))
				Button("➕") {
					isAdding(item.id)
				}
			}
		}
        .font(.title3)
        .fontWeight(.semibold)
		.contentShape(Rectangle()) // view는 그려진 모양 만큼만 클릭이 가능하므로. contentShape사용 -> 그려진 모양과 상관 없이 이 View의 사각형 영역 전체를 탭 영역으로 처리하라는 modifier
	}
}

#Preview {
	CartItemsView()
}

