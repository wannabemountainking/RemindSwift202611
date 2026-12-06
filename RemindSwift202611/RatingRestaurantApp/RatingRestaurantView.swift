//
//  RatingRestaurantView.swift
//  RemindSwift202611
//
//  Created by YoonieMac on 12/5/26.
//

import SwiftUI


struct RatingRestaurantView: View {
	
	/*
	 onSelect 클로져: 선언은 자식뷰, 로직 및 내용은 메인뷰, 호춢은 자식뷰의 별 버튼, 데이터는 몇 번째 별인지 숫자 (Int) (자식뷰 -> 부모뷰)
	 onClear 클로져: 선언은 자식뷰, 로직 및 내용은 메인뷰(각 뷰의 ratings를 0로), 호출은 자식뷰의 지우기 버튼, 데이터는 없고 이것이 눌렸다는 행위정보만 보내줌 (자식뷰 -> 부모뷰)
	 */
	
	@State private var tasteRating: Int = 0
	@State private var serviceRating: Int = 0
	
    var body: some View {
		ZStack {
			Color.green.opacity(0.3).ignoresSafeArea()
			
			VStack(alignment: .leading, spacing: 40) {
				VStack(spacing: 20) {
					RatingRowView(
						title: "맛",
						rating: tasteRating,
						onSelect: { ratingsValue in
							tasteRating = ratingsValue
						},
						onClear: {
							tasteRating = 0
						}
					)
					RatingRowView(
						title: "서비스",
						rating: serviceRating,
						onSelect: { ratingsValue in
							serviceRating = ratingsValue
						},
						onClear: {
							serviceRating = 0
						}
					)
				}
				if tasteRating != 0 && serviceRating != 0 {
					Text("평균: \(calcMean())")
				} else {
					Text("아직 평가 중")
				}
				
			}
		}
    }
	
	private func calcMean() -> String {
		return ((Double(tasteRating) + Double(serviceRating)) / 2).formatted(.number.precision(.fractionLength(1)))
	}
}

struct RatingRowView: View {
	
	let title: String
	let rating: Int
	
	let onSelect: (Int) -> Void
	let onClear: () -> Void
	
	var body: some View {
		HStack(spacing: 20) {
			Text(title)
			
			stars
			
			Button("지우기") {
				onClear()
			}
		}
	}
	
	private var stars: some View {
		HStack(spacing: 5) {
			ForEach(1..<6) { order in
				Button(
					action: {
						onSelect(order)
					},
					label: {
						Image(systemName: rating >= order ? "star.fill" : "star")
					}
				)
			}
		}
	}
}

#Preview {
    RatingRestaurantView()
}

