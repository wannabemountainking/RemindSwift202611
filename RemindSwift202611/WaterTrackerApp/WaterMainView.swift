//
//  WaterMainView.swift
//  RemindSwift202611
//
//  Created by YoonieMac on 12/9/26.
//

import SwiftUI

struct WaterMainView: View {
	
	// @State로 선언해서 뷰모델을 소유하고 관리함.
	@State private var vm: WaterTrackerViewModel = .init()
	
    var body: some View {
		ZStack {
			Color.green.opacity(0.3).ignoresSafeArea()
			VStack(alignment: .leading, spacing: 20) {
				WaterProgressView(vm: vm)
				
				WaterGoalView(vm: vm)
				
				WaterActionView(vm: vm)
			}
			.font(.title3)
			.padding(30)
		}
    }
}

#Preview {
    WaterMainView()
}
