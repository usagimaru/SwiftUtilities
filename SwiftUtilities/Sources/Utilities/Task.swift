//
//  Task.swift
//
//  Created by usagimaru on 2023/10/12.
//  Copyright © 2023 usagimaru.
//
//  https://www.swiftbysundell.com/articles/delaying-an-async-swift-task/

import Foundation

extension Task where Failure == Error {
	static func delayed(
		byTimeInterval delayInterval: TimeInterval,
		priority: TaskPriority? = nil,
		operation: @escaping @Sendable () async throws -> Success
	) -> Task {
		Task(priority: priority) {
			let delay = UInt64(delayInterval * 1_000_000_000)
			try await Task<Never, Never>.sleep(nanoseconds: delay)
			return try await operation()
		}
	}
}
