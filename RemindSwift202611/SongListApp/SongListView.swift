//
//  SongListView.swift
//  RemindSwift202611
//
//  Created by yoonie on 12/8/26.
//

import SwiftUI

struct Song: Identifiable {
    let id = UUID()
    let title: String
    let seconds: Int
    
    var minutesAndSeconds: String {
        let min = seconds / 60
		let sec = seconds % 60
		return "\(min):\(sec.formatted(.number.precision(.integerLength(2))))"
    }
}

struct SongListView: View {
	
	let songs: [Song] = [
		Song(title: "봄날", seconds: 222),
		Song(title: "밤편지", seconds: 253),
		Song(title: "좋은 날", seconds: 230)
	]
    
	// Song 구조체 전체가 아니랴 UUID만 저장한 이유: 곡 자체를 저장하면 나중에 목록의 곡의 상세정보를 수정해도 저장한 곡에는 반영되지 않음. 따라서 id만 저장하면 마치 메모리 주소만 기억하는 참조 처럼 곡 목록을 쓸 수 있다.
    @State private var selectedSongID: UUID? = nil
    @State private var playingSongID: UUID? = nil
    
    var body: some View {
		ZStack {
			Color.green.opacity(0.3).ignoresSafeArea()
			
			VStack(alignment: .leading, spacing: 20) {
				// 미니바
				// playSongID 만 보고 있으면 됨(파란 메모)
				HStack(spacing: 10) {
					Text("►")
					// 옵셔널은 여기서 한번만 사용하므로 ?? 언래핑 사용
					Text("지금 재생: \(songs.first(where: { $0.id == playingSongID })?.title ?? "발생 불가능한 상황")")
				}
				// 표시가 안될 때도 화면에 자리를 만들어 재생곡 상태 변경 시에도 흔들리지 않게 하는 방법 -> .opacity(0) 조절
				.opacity(playingSongID == nil ? 0 : 1)
				
				Divider()
				
				// 재생 곡 선택 리스트
				ForEach(songs) { song in
					HStack(spacing: 5){
						// 🔊 은 playingSongID (재생 중) 만 보면 됨 (파란 메모)
						Text(playingSongID == song.id ? "🔊" : "  ")
						Text(song.title)
							.padding(.trailing, 80)
						Text(song.minutesAndSeconds)
					}
					// 굵은 선 표시로 선택을 표시하는 것은 selectedSongID만 보면 됨(노란 메모)
					.fontWeight(selectedSongID == song.id ? Font.Weight.bold : .regular)
					.contentShape(Rectangle())
					.onTapGesture {
						selectedSongID = (selectedSongID == song.id) ? nil : song.id
					}
				}
				
				Divider()
				
				// 선택 상황 및 재생 버튼
				// 여기서 옵셔널 selectedSong은 여러번 사용되기 때문에 if let 언래핑
				if let selectedSongID,
				   let selectedSong = songs.first(where: { $0.id == selectedSongID }) {
					// 아래 문구는 selectedSongID만 보면 됨(노란 메모)
					Text("선택: \(selectedSong.title) · \(selectedSong.minutesAndSeconds)")
					// 버튼은 selectedSongID == playingSongID 조건에 따라서 정지 또는 재생이 되므로 두 곳을 모두 봐야 함. 특히 같으면 playingSongID를 nil로 만들고 다르면 바로 다른 곡(선택한 곡) 재생을 위해 playingSongID에 selectedSongID를 넣으면 됨.
					Button(selectedSongID == playingSongID ? "정지" : "재생") {
						playingSongID = (selectedSongID == playingSongID) ? nil : selectedSongID
					}
				} else {
					Text("곡을 선택하세요")
				}
			}
			.padding(.horizontal, 20)
		}
    }
}

#Preview {
    SongListView()
}
