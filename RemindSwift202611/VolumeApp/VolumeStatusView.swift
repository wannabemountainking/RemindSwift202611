//
//  VolumeStatusView.swift
//  RemindSwift202611
//
//  Created by YoonieMac on 12/3/26.
//

import SwiftUI

struct VolumeStatusView: View {
	
	/*
	 VolumeStatusView는 메인뷰에 데이터를 보내지 않는 서브뷰이다.
	 viewModel의 데이터인 currentVolume을 메인뷰(VolumePanelView)가 넘겨 주어 volume으로 받아 사용하기 때문에 간접적으로만 viewModel의 데이터와 공유된다
	 그러나 이 경우에는 뷰모델 객체를 통째로 공유하며 연결했다. 이 방법은 편하지만 뷰모델이 필요이상으로 노출된다(사용된다).
	 */
	
	@Bindable var vm: VolumeViewModel
	
    var body: some View {
		HStack(spacing: 20) {
			Text(vm.isMuted ? "🔇" : "🔊")
			Text(vm.isMuted ? "음소거" : "음량  \(Int(vm.currentVolume))")
		}
    }
}

#Preview {
    VolumeStatusView(vm: VolumeViewModel())
}
