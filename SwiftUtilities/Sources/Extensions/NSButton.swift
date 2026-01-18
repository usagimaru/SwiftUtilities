//
//  NSButton.swift
//
//  Created by usagimaru on 2023/10/11.
//

import Cocoa

extension NSButton {
	
	@IBInspectable var titleLocalizable: String {
		get {
			self.titleLocalizable
		}
		set {
			title = NSLocalizedString(newValue, comment: newValue)
		}
	}
	
	@IBInspectable var altTitleLocalizable: String {
		get {
			self.altTitleLocalizable
		}
		set {
			alternateTitle = NSLocalizedString(newValue, comment: newValue)
		}
	}
	
}
