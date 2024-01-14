//
//  String.swift
//
//  Copyright © 2018 usagimaru. All rights reserved.
//

import Cocoa

extension String {
	func localized() -> String {
		NSLocalizedString(self, comment: self)
	}
	
	func localizedMenuTitle() -> String {
		NSLocalizedString(self, tableName: "MainMenu", comment: self)
	}
	
	func size(ofFont font: NSFont) -> CGSize {
		(self as NSString).size(withAttributes: [.font: font])
	}
}
