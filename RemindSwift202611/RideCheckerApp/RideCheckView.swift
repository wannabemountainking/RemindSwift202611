//
//  RideCheckView.swift
//  RemindSwift202611
//
//  Created by YoonieMac on 12/7/26.
//

import SwiftUI


enum ReasonForFail {
	case ageCheck
	case heightCheck
	case guardianCheck
	
	var description: String {
		switch self {
		case .ageCheck: return "탑승 불가: 나이 제한이 있어요"
		case .heightCheck: return "탑승 불가: 키가 부족해요"
		case .guardianCheck: return "탑승 불가: 보호자와 함께 타야 해요"
		}
	}
}

enum PassSuccess {
	case fastPass
	case normalPass
	
	var description: String {
		switch self {
		case .fastPass: return "탑승 가능: 바로 입장 (빠른 입장권 있음)"
		case .normalPass: return "탑승 가능: 줄 서기 (빠른 입장권 없음)"
		}
	}
}

// 판정은 enum CheckResult로 하고 문구는 PassSuccess, ReasonForFail에서 설정
enum CheckResult {
	case passSuccess(category: PassSuccess)
	case failed(reason: ReasonForFail)
	
	var description: String {
		switch self {
		case .passSuccess(let pass):
			return pass.description
		case .failed(let reason):
			return reason.description
		}
	}
}

struct RideCheckView: View {
	
	@State private var height: Int = 115
	@State private var age: Int = 7
	@State private var hasGuardian: Bool = false
	@State private var hasFastPass: Bool = false
	
	var body: some View {
		ZStack {
			Color.green.opacity(0.3).ignoresSafeArea()
			
			VStack(spacing: 20) {
				VStack(alignment: .leading, spacing: 10) {
					HStack {
						Text("키")
						Spacer()
						HStack(spacing: 20) {
							Button("-") {
								if height > 90 {
									height -= 1
								}
							}
							
							Text("\(height) cm")
							
							Button("+") {
								if height < 200 {
									height += 1
								}
							}
						}
					}
					.padding(.horizontal, 50)
					
					HStack {
						Text("나이")
						Spacer()
						HStack(spacing: 20) {
							Button("-") {
								if age > 3 {
									age -= 1
								}
							}
							
							Text("\(age) 세")
							
							Button("+") {
								if age < 80 {
									age += 1
								}
							}
						}
					}
					.padding(.horizontal, 50)
					
					HStack {
						Text("보호자 동반")
						Spacer()
						Button(hasGuardian ? "동반" : "동반 안함") {
							hasGuardian.toggle()
						}
					}
					.padding(.horizontal, 50)
					
					HStack {
						Text("빠른 입장권")
						Spacer()
						Button(hasFastPass ? "있음" : "없음") {
							hasFastPass.toggle()
						}
					}
					.padding(.horizontal, 50)
				} //:VSTACK
				
				Divider()
				
				Text(checkResult.description)
					.foregroundStyle(hasPassed ? .green : .red)
				
				Button("탑승하기", action: { })
					.disabled(!hasPassed)
			} //:VSTACK
		} //:ZSTACK
	}//:body
	
	// 참이 되는 조건: checkResult 가 CheckResult.passSuccess 상태일 때
	private var hasPassed: Bool {
		switch checkResult {
		case .passSuccess:
			return true
		case .failed:
			return false
		}
	}
	
	private var checkResult: CheckResult {
		/*
		 나이 조건: 3~64세이면 통과 아니면 return .failed(reason: .ageCheck)
		 키 조건(cm):
			1) 90 ~ 109 조건이면 그냥 return failed(reason: .heightCheck)
			2) 110 ~ 119 조건이면
				(1) 보호자 동반이면
					- fastPass가 있으면 return PassSuccess.fastPass
					- fastPass가 없으면 return PassSuccess.normalPass
				(1) 보호자 동반 없으면 return failed(reason: .guardianCheck)
		모두 통과하면
		 - fastPass가 있으면 return PassSuccess.fastPass
		 - fastPass가 없으면 return PassSuccess.normalPass
		 */
		guard age < 65 else {
			return CheckResult.failed(reason: .ageCheck)
		}
		// [이전 방식] guard로 설정하여 절대 일어날 수 없는 일 (키 90 이하, 200 이상 설정) 에 대해 default 케이스에 return 할 것이 없어서 fatalError로 처리했음. 이건 위험함
		// [현재 방식] if로 마지막 갈래가 나머지 전부가 되어 fatalError 가 필요 없어짐
		if height < 110 {
			return CheckResult.failed(reason: .heightCheck)
		} else if height <= 119 {
			guard hasGuardian else {
				return CheckResult.failed(reason: .guardianCheck)
			}
			return passWithPermission
		} else {
			return passWithPermission
		}
	}
	
	private var passWithPermission: CheckResult {
		guard hasFastPass else {
			return CheckResult.passSuccess(category: .normalPass)
		}
		return CheckResult.passSuccess(category: .fastPass)
	}
}


#Preview {
    RideCheckView()
}
