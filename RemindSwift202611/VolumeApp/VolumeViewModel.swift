//
//  VolumeViewModel.swift
//  RemindSwift202611
//
//  Created by YoonieMac on 12/3/26.
//

import Foundation
import Observation


@Observable
final class VolumeViewModel {
	
	var currentVolume: Double = 40
	var isMuted: Bool = false
	
	func resetToDefault() {
		currentVolume = 40
		isMuted = false
	}
}
