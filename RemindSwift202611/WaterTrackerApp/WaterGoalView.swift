//
//  WaterGoalView.swift
//  RemindSwift202611
//
//  Created by YoonieMac on 12/9/26.
//

import SwiftUI

struct WaterGoalView: View {
	
	// 이 뷰도 만약 vm.goal += 1 이런 식으로 증감을 표현했다면 let으로 뷰모델을 받아도 잘 작동함(뷰모델이 참조형식인 class이기 때문에)
	// 그러나 만약 특정 UI의 Component가 Binding을 인수로 사용하는 경우에는 메인뷰에서 보내준 뷰모델을 @Bindable로 Binding도 시켜줘서 그 뷰모델의 속성을 인자로 보내줄 수 있다.
	@Bindable var vm: WaterTrackerViewModel
	
    var body: some View {
		HStack(spacing: 30) {
			Text("목표")
			HStack(spacing: 20) {
				
				Stepper(
					"\(vm.goal)잔",
					value: $vm.goal,
					in: 1...15,
					step: 1
				)
			}
			
			Spacer()
		}
    }
}

#Preview {
	WaterGoalView(vm: WaterTrackerViewModel())
}
