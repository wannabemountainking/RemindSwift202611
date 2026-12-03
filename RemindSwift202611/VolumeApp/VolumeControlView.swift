//
//  VolumeControlView.swift
//  RemindSwift202611
//
//  Created by YoonieMac on 12/3/26.
//

import SwiftUI

struct VolumeControlView: View {
	
	/*
	 currentVolume과 isMuted는 뷰모델과 연동할 필요가 있기 때문에 @Binding으로 메인뷰와의 연결통로를 만들어 데이터를 이동함
	 */
	
	@Binding var currentVol: Double
	@Binding var isMuted: Bool
	
    var body: some View {
		VStack(alignment: .leading, spacing: 20) {
			HStack(spacing: 20) {
				Text("음소거")
				Button(isMuted ? "켜기" : "끄기") {
					isMuted.toggle()
				}
			}
			HStack(spacing: 10) {
				Text("음량")
				Slider(
					value: $currentVol,
					in: 0...100,
					step: 1,
					label: { Text("음량") },
					minimumValueLabel: { Text("0") },
					maximumValueLabel: { Text("100") }
				)
				.disabled(isMuted)
			}

		}
    }
}

//#Preview {
//	VolumeControlView()
//}
