//
//  NSMenu.swift
//
//  Created by usagimaru on 2022/10/27.
//

import Cocoa

public extension NSMenu {
	
	@discardableResult
	func addItem(withTitle string: String,
				 image: NSImage? = nil,
				 action selector: Selector?,
				 keyEquivalent charCode: String = "") -> NSMenuItem {
		let item = addItem(withTitle: string, action: selector, keyEquivalent: charCode)
		item.image = image
		
		return item
	}
	
	convenience init(_ builder: () -> [NSMenuItem], title: String = "") {
		self.init()
		setItems(builder)
		self.title = title
		self.autoenablesItems = true
	}
	
	func setItems(_ builder: () -> [NSMenuItem]) {
		let menuItems = builder()
		self.items = menuItems
	}
	
	func addItems(_ builder: () -> [NSMenuItem]) {
		let menuItems = builder()
		if !menuItems.isEmpty {
			self.items.append(contentsOf: menuItems)
		}
	}
	
	func insertItems(_ builder: () -> [NSMenuItem], at index: Int) {
		let menuItems = builder()
		if !menuItems.isEmpty {
			self.items.insert(contentsOf: menuItems, at: index)
		}
	}
	
	func menuItem(for identifier: NSUserInterfaceItemIdentifier) -> NSMenuItem? {
		items.first { $0.identifier == identifier }
	}

	/// Removes consecutive separators and separators at the edges
	func optimizeSeparators() {
		var isAfterSeparatorOrTop = true
		for item in items where !item.isHidden {
			if item.isSeparatorItem {
				if isAfterSeparatorOrTop {
					removeItem(item)
				}
				else {
					isAfterSeparatorOrTop = true
				}
			}
			else {
				isAfterSeparatorOrTop = false
			}
		}

		while let last = items.last(where: { !$0.isHidden }), last.isSeparatorItem {
			removeItem(last)
		}
	}

	@MainActor
	static func menuBarHeight() -> CGFloat {
		NSApp.mainMenu?.menuBarHeight ?? 0
	}
	
	static let StandardMenuBarHeight_From_Tahoe: CGFloat = 30
	// Ref: https://bjango.com/articles/designingmenubarextras/
	static let StandardMenuBarHeight_From_BigSur: CGFloat = 24
	static let StandardMenuBarHeight_From_Yosemite: CGFloat = 22
	
	@MainActor
	static func isStandardMenuBarSize() -> Bool {
		menuBarHeight() <= StandardMenuBarHeight_From_Tahoe
	}
	
}
