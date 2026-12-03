//
//  VolumeStatusView.swift
//  RemindSwift202611
//
//  Created by YoonieMac on 12/3/26.
//

import SwiftUI

struct VolumeStatusView: View {
	
	/*
	 currentVolume은 메인뷰로부터 데이터를 받기만 할 뿐이기 때문에 상수로 받아 처리함
	 */
	
	let volume: Double
	
    var body: some View {
		HStack(spacing: 20) {
			Text("🔊")
			Text("음량  \(Int(volume))")
		}
    }
}

#Preview {
    VolumeStatusView(volume: 40)
}
