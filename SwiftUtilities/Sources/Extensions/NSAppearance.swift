//
//  NSAppearance.swift
//
//  Copyright © 2019 usagimaru. All rights reserved.
//

import Cocoa

extension NSAppearance {
	
	static func isDarkMode() -> Bool {
		if #available(macOS 10.14, *) {
			return NSApp.effectiveAppearance.name == .darkAqua
		}
		return false
	}
	
	/// アピアランスを再適用
	static func perform(_ closure: () -> (Void)) {
		if #available(macOS 11.0, *) {
			NSAppearance.currentDrawing().performAsCurrentDrawingAppearance(closure)
		}
		else {
			// https://stackoverflow.com/questions/52504872/updating-for-dark-mode-nscolor-ignores-appearance-changes
			
			let prevAppearance = NSAppearance.current
			NSAppearance.current = NSApp.effectiveAppearance
			defer {
				NSAppearance.current = prevAppearance
			}
			closure()
		}
	}
	
}

extension NSNotification.Name {
	/// アピアランス変更を通知
	public static let applicationAppearanceChanged = NSNotification.Name("applicationAppearanceChanged")
}

