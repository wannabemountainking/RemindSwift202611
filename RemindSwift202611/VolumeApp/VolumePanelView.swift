//
//  VolumePanelView.swift
//  RemindSwift202611
//
//  Created by YoonieMac on 12/3/26.
//

import SwiftUI

struct VolumePanelView: View {
	
	/*
	 VolumePanelView는 메인 뷰이다.
	 viewModel을 @State 상태로 사용해서 뷰모델의 속성과 메서드를 사용해서 전체 뷰를 컨트롤한다.
	 
	 */
	
	@State private var vm: VolumeViewModel = .init()
	@State private var isDetailOn: Bool = false
	
    var body: some View {
		ZStack {
			Color.green.opacity(0.3).ignoresSafeArea()
			
			VStack(alignment: .leading, spacing: 20) {
				VolumeStatusView(vm: vm)
				
				VolumeControlView(vm: vm)
				
				Button("자세히 보기") {
					isDetailOn.toggle()
				}
				
				if isDetailOn {
					Text("마지막 조정: \(vm.lastControl.text)")
				} else {
					Text("")
				}
				
				Button("기본값") {
					vm.resetToDefault()
				}
				
				Spacer()
			}
			.padding(40)
		}
    }
}

#Preview {
    VolumePanelView()
}
