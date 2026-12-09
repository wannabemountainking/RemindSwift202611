//
//  WaterProgressView.swift
//  RemindSwift202611
//
//  Created by YoonieMac on 12/9/26.
//

import SwiftUI

struct WaterProgressView: View {
	
	// 값을 보여주기만 하는 뷰이기 때문에 뷰모델을 let으로 받아 처리하거나 뷰모델의 해당 속성을 let으로 받아 처리함.
	let vm: WaterTrackerViewModel
	
    var body: some View {
		
		if vm.goal != 0 && vm.cups >= vm.goal {
			Text("🎉 목표 달성")
		} else {
			HStack(spacing: 10) {
				Text("💧")
				Text("오늘")
				Text("\(vm.cups)")
				Text("/")
				Text("\(vm.goal)잔")
				Spacer()
			}
		}
    }
}

#Preview {
	WaterProgressView(vm: WaterTrackerViewModel())
}
