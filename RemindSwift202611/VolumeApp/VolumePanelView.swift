//
//  VolumePanelView.swift
//  RemindSwift202611
//
//  Created by YoonieMac on 12/3/26.
//

import SwiftUI

struct VolumePanelView: View {
	
	@State private var vm: VolumeViewModel = .init()
	@State private var isDetailOn: Bool = false
	
    var body: some View {
		ZStack {
			Color.green.opacity(0.3).ignoresSafeArea()
			
			VStack(alignment: .leading, spacing: 30) {
				VolumeStatusView(volume: vm.currentVolume)
				
				VolumeControlView(
					currentVol: $vm.currentVolume,
					isMuted: $vm.isMuted
				)
				
				Button("자세히 보기") {
					isDetailOn.toggle()
				}
				
				
			}
			.padding(.horizontal, 20)
		}
    }
}

#Preview {
    VolumePanelView()
}
