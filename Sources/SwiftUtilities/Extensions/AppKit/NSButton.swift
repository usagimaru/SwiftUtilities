//
//  NSButton.swift
//
//  Created by usagimaru on 2023/10/11.
//

import Cocoa

public extension NSButton {
	
	@IBInspectable var titleLocalizable: String {
		get {
			self.title
		}
		set {
			title = NSLocalizedString(newValue, comment: newValue)
		}
	}

	@IBInspectable var altTitleLocalizable: String {
		get {
			self.alternateTitle
		}
		set {
			alternateTitle = NSLocalizedString(newValue, comment: newValue)
		}
	}
	
}
