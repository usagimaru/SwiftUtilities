//
//  NSMenuItem.swift
//
//  Copyright © 2019 usagimaru. All rights reserved.
//

import Cocoa

extension NSMenuItem {
	
	@IBInspectable var titleLocalizable: String {
		get {
			return self.titleLocalizable
		}
		set {
			self.title = NSLocalizedString(newValue, comment: newValue)
		}
	}
	
	convenience init(title: String,
					 action: Selector? = nil,
					 target: AnyObject? = nil,
					 image: NSImage? = nil,
					 state: NSControl.StateValue = .off,
					 isEnabled: Bool = true,
					 isAlternate: Bool = false,
					 representedObject: Any? = nil,
					 view: NSView? = nil,
					 toolTip: String? = nil,
					 tag: Int = 0) {
		self.init(title: title, action: action, keyEquivalent: "")
		self.target = target
		self.image = image
		self.state = state
		self.isEnabled = isEnabled
		self.isAlternate = isAlternate
		self.representedObject = representedObject
		self.view = view
		self.toolTip = toolTip
		self.tag = tag
	}
	
	convenience init(attributedTitle: NSAttributedString,
					 action: Selector? = nil,
					 target: AnyObject? = nil,
					 image: NSImage? = nil,
					 state: NSControl.StateValue = .off,
					 isEnabled: Bool = true,
					 isAlternate: Bool = false,
					 representedObject: Any? = nil,
					 view: NSView? = nil,
					 toolTip: String? = nil,
					 tag: Int = 0) {
		self.init(title: "", action: action, keyEquivalent: "")
		self.attributedTitle = attributedTitle
		self.target = target
		self.image = image
		self.state = state
		self.isEnabled = isEnabled
		self.isAlternate = isAlternate
		self.representedObject = representedObject
		self.view = view
		self.toolTip = toolTip
		self.tag = tag
	}
	
	@discardableResult
	func monospacedDigitTitle() -> NSMenuItem {
		attributedTitle = NSAttributedString(string: title, attributes: [
			.font : NSFont.monospacedDigitSystemFont(ofSize: NSFont.systemFontSize, weight: .regular)
		])
		return self
	}
	
}
