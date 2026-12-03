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
	 계산 프로퍼티로 가능한 값: fahrenheit, temperatureInfo(온도에 따른 커멘트와 그에 맞는 색)
	 필요 메서드 :
		- 최고 기온을 결정하는 로직 checkHighestTemperature()
		- 기온 초기화 로직: reset()
	 */
	@State private var currentCelsius: Double = 22
	@State private var highestTemperatureToday: Double = 22
	
    var body: some View {
		ZStack {
			Color.green.opacity(0.3).ignoresSafeArea()
			
			VStack(spacing: 50) {
				VStack(alignment: .center, spacing: 20) {
					HStack {
						Button("➖") {
							// - minus button pressed
							if currentCelsius > -10 {
								currentCelsius -= 1
							}
						}
						
						Spacer()
						
						Text("\(currentCelsius.formatted())℃")
						
						Spacer()
						
						Button("➕") {
							// + plus button pressed
							if currentCelsius < 40 {
								currentCelsius += 1
								checkHighestTemperature()
							}
						}
					} //:HSTACK
					
					Text("\(fahrenheit.formatted(.number.precision(.fractionLength(1))))℉")
					
					Text("\(temperatureInfo.comment)")
						.fontWeight(.black)
						.foregroundStyle(temperatureInfo.color)
					
				} //:VSTACK
				.font(.title)
				.padding(.horizontal, 70)
				
				VStack(alignment: .leading, spacing: 20) {
					Text("오늘 최고:   \(highestTemperatureToday.formatted())℃")
					Button("초기화") {
						reset()
					}
				} //:VSTACK
				.font(.title)
				.frame(maxWidth: .infinity, alignment: .leading)
				.padding(.horizontal, 70)
			} //:VSTACK
		} //:ZSTACK
    }//:body
	
	private var fahrenheit: Double {
		return ((currentCelsius * 9) / 5 + 32)
	}
	
	private var temperatureInfo: (comment: String, color: Color) {
        switch currentCelsius {
		case let x where x >= -10 && x <= 10: return (comment: "추워요", color: Color.blue)
		case let x where x > 10 && x < 28: return (comment: "적당해요", color: Color.orange)
		case let x where x >= 28 && x <= 40: return (comment: "더워요", color: Color.red)
		default: return ("범위 밖입니다", Color.clear)
        }
	}
    /*
	 최고온도를 계산 프로퍼티로 하지 못한 이유: 최고 기록은 지금 온도만으로는 알 수 없고, 지나간 온도들의 기록이 필요함
	 */
    private func checkHighestTemperature() {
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
