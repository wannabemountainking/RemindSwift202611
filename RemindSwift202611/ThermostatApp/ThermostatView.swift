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
	
	private var fahrenheit: Double {
		let fahrenheitDouble = ((currentCelsius * 9) / 5 + 32)
        return (fahrenheitDouble * 10).rounded() / 10
	}
	
	private var commentForTemperature: String {
        switch fahrenheit {
        case let x where x >= -10 && x <= 10: return "추워요"
        case let x where x > 10 && x <= 28: return "적당해요"
        case let x where x > 28 && x <= 40: return "추워요"
        default: return "범위 밖입니다"
        }
	}
    
    private func checkHighestTemperature(temperature: Double) {
        guard highestTemperatureToday < currentCelsius else {return}
        highestTemperatureToday = currentCelsius
    }
    
    private func reset() {
        currentCelsius = 22
        highestTemperatureToday = 22
    }
	
}

#Preview {
    ThermostatView()
}
