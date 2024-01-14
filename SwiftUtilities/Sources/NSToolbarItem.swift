//
//  NSToolbarItem.swift
//
//  Created by usagimaru on 2021/03/05.
//

import Cocoa

extension NSToolbarItem {
	static func toolbarItem(itemIdentifier: NSToolbarItem.Identifier,
							label: String? = nil,
							paletteLabel: String? = nil,
							toolTip: String? = nil,
							target: AnyObject? = nil,
							action: Selector?,
							image: NSImage? = nil,
							view: NSView? = nil,
							isBordered: Bool = true,
							isNavigational: Bool = false) -> NSToolbarItem {
		let item = NSToolbarItem(itemIdentifier: itemIdentifier)
		item.label = label ?? ""
		item.paletteLabel = paletteLabel ?? ""
		item.toolTip = toolTip
		item.image = image
		item.view = view
		item.isBordered = isBordered
		item.target = target
		item.action = action
		item.isNavigational = isNavigational
		return item
	}
}

extension NSMenuToolbarItem {
	
	func setMenuItems(_ builder: () -> [NSMenuItem]) {
		self.menu = NSMenu(builder)
	}
	
}
