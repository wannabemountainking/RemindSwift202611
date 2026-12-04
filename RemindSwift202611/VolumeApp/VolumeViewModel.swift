//
//  VolumeViewModel.swift
//  RemindSwift202611
//
//  Created by YoonieMac on 12/3/26.
//

import Foundation
import Observation


enum Control {
	case appStarted
	case sliderMoved
	case muteModeOn
	case muteModeOff
	
	var text: String {
		switch self {
		case .appStarted: return "아직 없음"
		case .sliderMoved: return "음량 슬라이더"
		case .muteModeOn, .muteModeOff: return "음소거 토글"
		}
	}
}


@Observable
final class VolumeViewModel {
	
	var currentVolume: Double = 40
	var isMuted: Bool = false
	
	/*
	 마지막 조정 컨트롤은 뷰모델의 속성에 놓고 각 뷰에서 상태를 기록하고 뷰모델에서 읽는 형태를 취함.
	 이 컨트롤도 데이터와 로직은 뷰모델에 라는 원칙을 따라 뷰모델에 위치해 있고 여러 곳에서 접근하여 수정하지만 어디 있는지 찾게 쉽게 뷰모델이 적당한 위치라고 생각한다.
	 */
	
	var lastControl: Control = Control.appStarted
	
	func muteButtonTapped() {
		isMuted.toggle()
		lastControl = isMuted ? Control.muteModeOn : Control.muteModeOff
	}
	
	func resetToDefault() {
		currentVolume = 40
		isMuted = false
		lastControl = Control.appStarted
	}
}
