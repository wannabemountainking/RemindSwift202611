//
//  SmallTodoView.swift
//  RemindSwift202611
//
//  Created by YoonieMac on 12/2/26.
//

import SwiftUI

struct SmallTodo: Identifiable {
	let id = UUID()
	let content: String
	var isDone: Bool = false
}

struct SmallTodoView: View {
	
	/*
	 상태로 저장한 값 : todos 목록 -> 원본이라서 저장
	 상태로 저장하지 않고 계산 프로퍼티로 처리: todos를 활용해 연산 가능해서 저장 하지 않음
	 */
	
	@State private var todos: [SmallTodo] = [
		SmallTodo(content: "물 마시기", isDone: true),
		SmallTodo(content: "산책하기"),
		SmallTodo(content: "책 읽기")
	]
	
    var body: some View {
		ZStack {
			Color.green.opacity(0.3).ignoresSafeArea()
			
			VStack(alignment: .leading, spacing: 20) {
				Text("남은 할 일: \(numberOfTodosLeft)개")
					.font(.largeTitle)
				Divider()
				ForEach(todos) { todo in
					HStack(spacing: 20) {
						Text(todo.isDone ? "✅" : "🔲")
						Text(todo.content)
					}
					.font(.title2)
					.contentShape(Rectangle())
					.onTapGesture {
						// 항목을 눌렀을 때 해야 할 일: todos의 해당 todo의 isDone 상태 변경
						switchStateOfTodo(todo: todo)
					}
				}
				
				Divider()
				// "" 빈칸은 자리를 차지해서 UI가 흔들리지 않게 하기 위함.
				Text(allDone ? "🎉   오늘 끝!" : "")

			}
			.frame(maxWidth: .infinity, alignment: .leading)
			.padding(30)
		}
    }
	
	private var allDone: Bool {
		numberOfTodosLeft == 0
	}
	
	private var numberOfTodosLeft: Int {
		todos.filter { $0.isDone == false }.count
	}
	
	private func switchStateOfTodo(todo: SmallTodo) {
		if let currentIndex = todos.firstIndex(where: { $0.id == todo.id }) {
			todos[currentIndex].isDone.toggle()
		}
	}
}

#Preview {
    SmallTodoView()
}
