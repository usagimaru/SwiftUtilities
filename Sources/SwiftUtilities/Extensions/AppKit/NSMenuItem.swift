//
//  NSMenuItem.swift
//
//  Copyright © 2019 usagimaru. All rights reserved.
//

import Cocoa

public extension NSMenuItem {
	
	@IBInspectable var titleLocalizable: String {
		get {
			self.title
		}
		set {
			self.title = NSLocalizedString(newValue, comment: newValue)
		}
	}
	
	convenience init(title: String,
					 subtitle: String? = nil,
					 action: Selector? = nil,
					 keyEquivalent: String = "",
					 keyEquivalentModifierMask: NSEvent.ModifierFlags = .command,
					 target: AnyObject? = nil,
					 image: NSImage? = nil,
					 badge: NSMenuItemBadge? = nil,
					 state: NSControl.StateValue = .off,
					 isEnabled: Bool = true,
					 isAlternate: Bool = false,
					 isHidden: Bool = false,
					 indentationLevel: Int = 0,
					 submenu: NSMenu? = nil,
					 representedObject: Any? = nil,
					 view: NSView? = nil,
					 toolTip: String? = nil,
					 identifier: NSUserInterfaceItemIdentifier? = nil,
					 tag: Int = 0) {
		self.init(title: title, action: action, keyEquivalent: keyEquivalent)
		self.keyEquivalentModifierMask = keyEquivalentModifierMask
		self.subtitle = subtitle
		self.target = target
		self.image = image
		self.badge = badge
		self.state = state
		self.isEnabled = isEnabled
		self.isAlternate = isAlternate
		self.isHidden = isHidden
		self.indentationLevel = indentationLevel
		self.submenu = submenu
		self.representedObject = representedObject
		self.view = view
		self.toolTip = toolTip
		self.identifier = identifier
		self.tag = tag
	}
	
	convenience init(attributedTitle: NSAttributedString,
					 subtitle: String? = nil,
					 action: Selector? = nil,
					 keyEquivalent: String = "",
					 keyEquivalentModifierMask: NSEvent.ModifierFlags = .command,
					 target: AnyObject? = nil,
					 image: NSImage? = nil,
					 badge: NSMenuItemBadge? = nil,
					 state: NSControl.StateValue = .off,
					 isEnabled: Bool = true,
					 isAlternate: Bool = false,
					 isHidden: Bool = false,
					 indentationLevel: Int = 0,
					 submenu: NSMenu? = nil,
					 representedObject: Any? = nil,
					 view: NSView? = nil,
					 toolTip: String? = nil,
					 identifier: NSUserInterfaceItemIdentifier? = nil,
					 tag: Int = 0) {
		self.init(title: "", action: action, keyEquivalent: keyEquivalent)
		self.keyEquivalentModifierMask = keyEquivalentModifierMask
		self.attributedTitle = attributedTitle
		self.subtitle = subtitle
		self.target = target
		self.image = image
		self.badge = badge
		self.state = state
		self.isEnabled = isEnabled
		self.isAlternate = isAlternate
		self.isHidden = isHidden
		self.indentationLevel = indentationLevel
		self.submenu = submenu
		self.representedObject = representedObject
		self.view = view
		self.toolTip = toolTip
		self.identifier = identifier
		self.tag = tag
	}
	
	static func sectionHeader(title: String,
							  subtitle: String? = nil,
							  image: NSImage? = nil,
							  badge: NSMenuItemBadge? = nil,
							  representedObject: Any? = nil,
							  toolTip: String? = nil,
							  tag: Int = 0) -> NSMenuItem {
		let item = NSMenuItem.sectionHeader(title: title)
		item.subtitle = subtitle
		item.image = image
		item.badge = badge
		item.representedObject = representedObject
		item.toolTip = toolTip
		item.tag = tag
		return item
	}

	@discardableResult
	func monospacedDigitTitle() -> NSMenuItem {
		attributedTitle = NSAttributedString(string: title, attributes: [
			.font : NSFont.monospacedDigitSystemFont(ofSize: NSFont.systemFontSize, weight: .regular)
		])
		return self
	}
	
}
