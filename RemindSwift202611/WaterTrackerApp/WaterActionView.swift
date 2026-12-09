//
//  WaterActionView.swift
//  RemindSwift202611
//
//  Created by YoonieMac on 12/9/26.
//

import SwiftUI

struct WaterActionView: View {
	
	// 뷰모델의 속성이나 메서드를 변경, 사용하지만 뷰모델은 class이기 때문에 참조이기 때문에 let으로 뷰모델을 받더라도 속성을 바꾸는 메서드를 사용하는 것은 문제가 없으므로 let으로 뷰모델을 받을 수 있음
	let vm: WaterTrackerViewModel
	
    var body: some View {
		HStack(spacing: 30) {
			Button("한 잔 마셨어요") {
				vm.addCup()
			}
			
			Button("초기화") {
				vm.reset()
			}
		}
    }
}

#Preview {
	WaterActionView(vm: WaterTrackerViewModel())
}
