//
//  Weak.swift
//
//  Created by usagimaru on 2023/08/02.
//

import Foundation

/// 弱参照化するためのコンテナ
struct Weak<Object>: Hashable where Object: AnyObject, Object: Hashable {
	
	weak var object: Object?
	
	init(_ obj: Object) {
		self.object = obj
	}
	
	func hash(into hasher: inout Hasher) {
		hasher.combine("Weak")
		hasher.combine(object)
	}
	
	static func == (lhs: Weak<Object>, rhs: Weak<Object>) -> Bool {
		lhs.object == rhs.object
	}
	
}
