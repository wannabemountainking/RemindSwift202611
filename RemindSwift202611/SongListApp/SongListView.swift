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
        return "\(min):\(sec)"
    }
}

struct SongListView: View {
    
    @State private var selectedSongID: UUID? = nil
    @State private var playingSongID: UUID? = nil
    
    var body: some View {
        Text(/*@START_MENU_TOKEN@*/"Hello, World!"/*@END_MENU_TOKEN@*/)
    }
}

#Preview {
    SongListView()
}
