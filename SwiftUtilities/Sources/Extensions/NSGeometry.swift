//
//  NSGeometry.swift
//
//  Created by usagimaru on 2025/03/23.
//

import Cocoa

extension NSEdgeInsets {
	
	var horizontalInsets: CGFloat {
		self.left + self.right
	}
	
	var verticalInsets: CGFloat {
		self.top + self.bottom
	}
	
	init(horizontal: CGFloat, vertical: CGFloat) {
		self.init(top: vertical, left: horizontal, bottom: vertical, right: horizontal)
	}
	
	mutating func setHorizontal(_ value: CGFloat) {
		self.left = value
		self.right = value
	}
	
	mutating func setVertical(_ value: CGFloat) {
		self.top = value
		self.bottom = value
	}
	
}
