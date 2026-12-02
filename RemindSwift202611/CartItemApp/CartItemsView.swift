//
//  ContentView.swift
//  RemindSwift202611
//
//  Created by YoonieMac on 11/26/26.
//

import SwiftUI

struct CartItemsView: View {
	
	@State private var cartVM: CartItemsViewModel = .init()
	/*
	 isSelected(목록항목을 눌렀다는 flag) 와 currentItem(클릭한 목록 항목)을 currentItem으로 통일해서 제어한 이유
		- 이미 가진 값으로 계산할 수 있다면 저장하지 않는다는 원칙 (isSelected는 currentItem != nil의 조건과 동일)
		- currentItem: CartItem? 은 nil이 클릭이 아무것도 안된 상태를 표현할 수 있음. .onTapGesture에서 로직 사용
	 */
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
							// "▶︎" 표시가 뜨면 ItemView 각각의 줄이 헝클어져서 이를 맞춰세우기 위해 모든 줄의 앞을 같은 간격으로 띄어씀
							if currentItem?.id == item.id {
								Text("►")
							} else {
								Text("  ")
							}
							
							/*
							 클로저로 데이터 전달시 (서브 -> 메인) 메인뷰의 역할
							 - 클로저를 담을 프로퍼티 선언은 필요 없음
							 - 작동 로직 내용을 작성
							 - 서브뷰가 자료를 보내면 그때 바로 실행.(데이터 전달이 포함됨)
							 */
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
	 #서브뷰에서 메인뷰로 데이터 전달(클로저)
	 서브뷰에서 데이터를 메인뷰에 반영하기 위해 클로저를 만들어야 함 (데이터를 서브뷰 -> 메인뷰로 전달)
	 1. 선언: 서브뷰
	 2. 내용을 쓰는 주체(실행 코드를 넣는 뷰): 메인뷰
	 3. 호출 주체: 서브뷰에서 클로저 호출
	 4. 작업 흐름:
		메인뷰에서 서브뷰를 호출
		-> 메인뷰에서 서브뷰 속성에 클로저 로직을 미리 정해 줌 (여기까지는 클로저 실행 안됨)
		서브뷰에서 특정 데이터를 메인뷰에 올려줄 때 또는 로직을 수행해야 할때
		-> 데이터를 클로져의 인자에 탑재 -> 메인뷰에 이미 설정된 클로저 로직 수행 -> 메인뷰에서 로직 수행. 이때 데이터를 가져옴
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

