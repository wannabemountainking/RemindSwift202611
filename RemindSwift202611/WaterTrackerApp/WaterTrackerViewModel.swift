//
//  WaterTrackerViewModel.swift
//  RemindSwift202611
//
//  Created by YoonieMac on 12/9/26.
//

import Foundation
import Observation


@Observable
final class WaterTrackerViewModel {
	
	var cups: Int = 0
	var goal: Int = 8
	
	func addCup() {
		cups += 1
	}
	
	func reset() {
		cups = 0
		goal = 8
	}
}
