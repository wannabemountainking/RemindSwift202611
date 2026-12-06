//
//  ContactCardView.swift
//  RemindSwift202611
//
//  Created by YoonieMac on 12/6/26.
//

import SwiftUI


struct Contact: Identifiable {
	let id = UUID()
	let name: String
	var nickname: String?
	var phone: String?
}

struct ContactCardView: View {
	
	let sample: [Contact] = [
		Contact(name: "김하늘", nickname: "하늘이", phone: "010-1234-5678"),
		Contact(name: "이도현", nickname: nil, phone: "010-9876-5432"),
		Contact(name: "박서준", nickname: "서준", phone: nil)
	]
	
	@State private var selectedContact: Contact? = nil
	// Bool로 전화 중 여부만 저장, 누구에게 걸었는지 모르므로 선택이 자주 바뀌면 직접 false로 꺼야 함.
	@State private var isCalling: Bool = false
	
    var body: some View {
		ZStack {
			Color.green.opacity(0.3).ignoresSafeArea()
			
			VStack(spacing: 20) {
				VStack(alignment: .leading) {
					ForEach(sample) { contact in
						HStack(spacing: 50) {
							// nickname이 nil일 때 정해진 방식이 있고 1번 사용하는 겂이어서 ?? 로 언래핑
							Text(contact.nickname ?? contact.name)
							// phone이 nil일 때 "번호 없음"으로 처리 가능하며 1번 사용하는 값이어서 ?? 로 언래핑
							Text(contact.phone ?? "번호없음")
							// 전화번호가 nil일 때 색이 회색이 되도록 설정
								.foregroundStyle(contact.phone == nil ? Color.gray : .primary)
							Spacer()

						}
						// selectedContact와 contact의 id를 비교해서 같으면 선택된 것이므로 .bold처리
						.fontWeight(selectedContact?.id == contact.id ? .bold : .regular)
						.frame(maxWidth: .infinity)
						.contentShape(Rectangle())
						.onTapGesture {
							// 같은 contact를 두번 누르면 선택 해제를 위해 selectedContact와 contact의 id 비교
							selectedContact = (selectedContact?.id == contact.id) ? nil : contact
							isCalling = false
						}
						.padding(.vertical, 3)
			
					}
				}
				
				Divider()
				
				VStack(alignment: .leading, spacing: 20) {
					//  selectedContact를 언래핑한 값을 이후 코드에서 다수 사용되어 if let 언래핑
					if let contactSelected = selectedContact {
						
						HStack(spacing: 15) {
							Text("선택: ")
							Text(contactSelected.name)
							Text("‧")
							// 값을 1번만 사용하며 대신 보여줄 글자가 있어서 ?? 로 언래핑
							Text(contactSelected.phone ?? "번호 없음")
							
							Spacer()
						}
						HStack {
							Spacer()
							Button("전화 걸기") {
								 isCalling = true
							}
							// 선택한 Contact의 전화번호가 nil이면 전화를 걸 수 없게 설정
							.disabled(contactSelected.phone == nil)
							Spacer()
						}
						
						Text(isCalling ? "\(contactSelected.name)에게 전화 거는 중" : "")
						
					} else {
						Text("연락처를 선택하세요")
					}
				}
			}
			.padding(50)
		}
    }
}

#Preview {
    ContactCardView()
}
