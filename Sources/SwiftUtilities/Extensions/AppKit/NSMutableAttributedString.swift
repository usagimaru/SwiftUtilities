//
//  NSAttributedString.swift
//
//  Created by usagimaru on 2023/06/19.
//

import Cocoa

public extension NSMutableAttributedString {
	
	var entireRange: NSRange {
		NSRange(location: 0, length: self.length)
	}
	
	@discardableResult
	func addingAttribute(_ key: NSAttributedString.Key, value: Any) -> NSMutableAttributedString {
		addAttribute(key, value: value, range: entireRange)
		return self
	}
	
	@discardableResult
	func font(_ value: NSFont) -> NSMutableAttributedString {
		addingAttribute(.font, value: value)
	}
	
	@discardableResult
	func foregroundColor(_ value: NSColor) -> NSMutableAttributedString {
		addingAttribute(.foregroundColor, value: value)
	}
	
	@discardableResult
	func paragraphStyle(_ value: NSParagraphStyle) -> NSMutableAttributedString {
		addingAttribute(.paragraphStyle, value: value)
	}
	
	func appending(_ another: NSAttributedString) -> NSMutableAttributedString {
		let r = NSMutableAttributedString()
		r.append(self)
		r.append(another)
		return r
	}
	
}
