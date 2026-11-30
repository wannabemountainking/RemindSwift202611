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
	@State private var itemSelected: Bool = false
	@State private var isOrdered: Bool = false
	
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
							if currentItem?.id == item.id && itemSelected {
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
							.background(currentItem?.id == item.id && itemSelected ? Color.green.opacity(0.32) : Color.clear)
							.onTapGesture {
								currentItem = item
								itemSelected.toggle()
								if !itemSelected {
									currentItem = nil
								}
								let _ = print(itemSelected)
							}
						}

					}
				}
                
				Divider()
                
				HStack {
					HStack(spacing: 20) {
						Text("\(currentItem?.name ?? "선택 없음")")
					}
                    
					Spacer()
                    
					Button("선택 해제") {
						currentItem = nil
						itemSelected = false
					}
					.disabled(currentItem == nil || !itemSelected)
					
				}
				VStack(alignment: .center, spacing: 30) {
				
					Button("주문하기") {
						isOrdered = cartVM.totalQuantity > 0
						cartVM.itemQuantityHasChanged = false
					}
					.disabled(cartVM.totalQuantity == Decimal(0))
					
					if !cartVM.itemQuantityHasChanged && isOrdered {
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
	ContentView()
}
