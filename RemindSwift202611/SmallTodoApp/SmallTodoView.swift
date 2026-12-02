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
	
	@State private var todos: [SmallTodo] = [
		SmallTodo(content: "물 마시기", isDone: true),
		SmallTodo(content: "산책하기"),
		SmallTodo(content: "책 읽기")
	]
	
    var body: some View {
		ZStack {
			Color.green.opacity(0.3).ignoresSafeArea()
			
			VStack(alignment: .leading, spacing: 20) {
				Text("남은 할 일: \(todosLeft)개")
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
				
				Text(hasAllTodosDone ? "🎉   오늘 끝!" : "")

			}
			.frame(maxWidth: .infinity, alignment: .leading)
			.padding(30)
		}
    }
	
	private var hasAllTodosDone: Bool {
		!todos.contains(where: { $0.isDone == false })
	}
	
	private var todosLeft: Int {
		todos.filter { !$0.isDone }.count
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
