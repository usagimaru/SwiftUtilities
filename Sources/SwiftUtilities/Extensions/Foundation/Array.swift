//
//  Array.swift
//
//  Copyright © 2019 usagimaru. All rights reserved.
//

import Foundation

public extension Array where Element: Hashable {
	
	/// Removes duplicates
	var uniques: Array {
		var buffer = Array()
		var added = Set<Element>()
		for elem in self {
			if !added.contains(elem) {
				buffer.append(elem)
				added.insert(elem)
			}
		}
		return buffer
	}
	
	mutating func unique() {
		self = self.uniques
	}

	/// Removes the specified object
	mutating func remove(_ object: Element) {
		removeAll(where: { $0 == object })
	}
	
}
