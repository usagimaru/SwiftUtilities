//
//  IndexPath.swift
//
//  Created by usagimaru on 2024/03/01.
//  Copyright © 2024 usagimaru
//

import Foundation

public extension IndexPath {
	
	enum IndexPathFromStringError: Error {
		case couldNotInitialize(String)
	}
	
	/// Initialize with description. e.g. "[2, 3, 12, 0, 4]"
	init(from description: String) throws {
		//let regex = /\[((.*)(, .*)*)\]/
		let regex = /\[((\d+)(, \d+)*)\]/
		if let match = description.firstMatch(of: regex)?.1 {
			let elements = try match.split(separator: ", ").map {
				guard let value = Int($0) else {
					throw IndexPathFromStringError.couldNotInitialize(description)
				}
				return value
			}
			self.init(indexes: elements)
		}
		else {
			throw IndexPathFromStringError.couldNotInitialize(description)
		}
	}
	
}
