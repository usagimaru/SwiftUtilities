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
	
	/// 外観を再適用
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
	
	/// 外観を AppearanceSetting で設定
	static func updateAppearance(_ newAppearanceSetting: AppearanceSetting) {
		NSApp.appearance = newAppearanceSetting.appearance()
	}
	
	/// 外観を AppearanceSetting の rawValue で設定
	static func updateAppearance(_ rawAppearanceSettingString: String) {
		if let v = AppearanceSetting(rawValue: rawAppearanceSettingString) {
			NSApp.appearance = v.appearance()
		}
	}
	
}

extension NSNotification.Name {
	/// アピアランス変更を通知
	public static let applicationAppearanceChanged = NSNotification.Name("applicationAppearanceChanged")
}

enum AppearanceSetting: String {
	case system
	case light
	case dark
	
	func appearance() -> NSAppearance? {
		var expectedAppearance: NSAppearance?
		switch self {
			case .light:
				expectedAppearance = NSAppearance(named: .aqua)
				
			case .dark:
				expectedAppearance = NSAppearance(named: .darkAqua)
				
			default:
				NSApp.appearance = nil
		}
		
		if let expectedAppearance, let name = expectedAppearance.bestMatch(from: [
			.aqua,
			.darkAqua,
			.vibrantLight,
			.vibrantDark,
			.accessibilityHighContrastAqua,
			.accessibilityHighContrastVibrantLight,
			.accessibilityHighContrastVibrantDark
		]) {
			return NSAppearance(named: name)
		}
		else {
			return nil
		}
	}
}

