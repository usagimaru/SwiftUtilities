//
//  Array.swift
//
//  Copyright © 2019 usagimaru. All rights reserved.
//

import Foundation

public extension Array where Element: Hashable {
	
	/// 重複を除外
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

	/// 指定オブジェクトを削除
	mutating func remove(_ object: Element) {
		removeAll(where: { $0 == object })
	}
	
}
