//
//  ThermostatView.swift
//  RemindSwift202611
//
//  Created by YoonieMac on 12/2/26.
//

import SwiftUI

struct ThermostatView: View {
	
	/*
	 저장할 값: currentCelsius, highestTemperatureToday
	 계산 프로퍼티로 가능한 값: fahrenheit, commentForTemperature
	 필요 메서드 :
		- 최고 기온을 결정하는 로직 checkHighestTemperature(temperature: Double)
		- 기온 초기화 로직: reset()
	 */
	@State private var currentCelsius: Double = 22
	@State private var highestTemperatureToday: Double = 22
	
    var body: some View {
        Text(/*@START_MENU_TOKEN@*/"Hello, World!"/*@END_MENU_TOKEN@*/)
    }
	
	private var fahrenheit: String {
		let fahrenheitDouble = ((currentCelsius * 9) / 5 + 32)
		return fahrenheitDouble
			.formatted(
				.number
					.precision(
						.fractionLength(1)
					)
			)
	}
	
	private var commentForTemperature: String {
		return ""
	}
	
}

#Preview {
    ThermostatView()
}
