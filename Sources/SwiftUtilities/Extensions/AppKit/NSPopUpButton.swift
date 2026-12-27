//
//  NSPopUpButton.swift
//
//  Created by usagimaru on 2022/12/31.
//

import Cocoa

public extension NSPopUpButton {
	
	func selectItem(withIdentifier identifier: NSUserInterfaceItemIdentifier) {
		if let index = self.itemArray.firstIndex(where: { item in
			item.identifier == identifier
		}) {
			selectItem(at: index)
		}
	}
	
}
