//
//  VolumeControlView.swift
//  RemindSwift202611
//
//  Created by YoonieMac on 12/3/26.
//

import SwiftUI

struct VolumeControlView: View {
	
	/*
	 VolumeControlView는 currentVolume과 isMuted, lastControldmf viewModel과 연결하여 값을 서로 반영해야 하는 서브뷰이다
	 viewModel과는 메인뷰가 갖고 있는 viewmodel인 @State 변수를 @Binding 변수로 받아서 뷰모델 - 메인뷰 - VolumeControlView 를 잇는 상호 데이터 연결 통로를 확보해서 연동시킬 수 있다(이전 코드). 즉 @Binding 형태로 들고 쓸쓰도 있다.
	 단, 여기서는 실험적으로 전체 뷰모델 객체를 공유하는 방식(뷰모델의 프로퍼티나 메서드를 많이 쓸 때 사용)으로 @Bindable로 뷰모델을 직접 참조 사용할 수 있게 바꾸었다. 단 isMuted는 뷰모델에서 로직을 처리하므로 $를 쓰지 않았고 슬라이더 UI는 $을 써서 binding해서 씀
	 */
	
	@Bindable var vm: VolumeViewModel
	
    var body: some View {
		VStack(alignment: .leading, spacing: 20) {
			HStack(spacing: 20) {
				Text("음소거")
				Button(vm.isMuted ? "켜기" : "끄기") {
					vm.muteButtonTapped()
				}
			}
			HStack(spacing: 10) {
				Text("음량")
				Slider(
					value: $vm.currentVolume,
					in: 0...100,
					step: 1,
					label: { Text("음량") },
					minimumValueLabel: { Text("0") },
					maximumValueLabel: { Text("100") },
					onEditingChanged: { isEditing in
						if isEditing {
							vm.lastControl = Control.sliderMoved
						}
					}
				)
				.disabled(vm.isMuted)
			}

		}
    }
}

#Preview {
	VolumeControlView(vm: VolumeViewModel())
}
