//
//  Weak.swift
//
//  Created by usagimaru on 2023/08/02.
//

import Foundation

/// Container that holds an object weakly
public struct Weak<Object>: Hashable where Object: AnyObject, Object: Hashable {
	
	public weak var object: Object?
	
	public init(_ obj: Object) {
		self.object = obj
	}
	
	public func hash(into hasher: inout Hasher) {
		hasher.combine("Weak")
		hasher.combine(object)
	}
	
	public static func == (lhs: Weak<Object>, rhs: Weak<Object>) -> Bool {
		lhs.object == rhs.object
	}
	
}
