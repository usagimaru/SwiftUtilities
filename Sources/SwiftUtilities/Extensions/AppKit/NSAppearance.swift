//
//  NSAppearance.swift
//
//  Copyright © 2019 usagimaru. All rights reserved.
//

import Cocoa

@MainActor
public extension NSAppearance {
	
	static func isDarkMode() -> Bool {
		NSApp.effectiveAppearance.name == .darkAqua
	}
	
	/// Reapplies the appearance
	static func perform(_ closure: () -> Void) {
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
	
	/// Sets the appearance with AppearanceSetting
	static func updateAppearance(_ newAppearanceSetting: AppearanceSetting) {
		NSApp.appearance = newAppearanceSetting.appearance()
	}
	
	/// Sets the appearance with the rawValue of AppearanceSetting
	static func updateAppearance(_ rawAppearanceSettingString: String) {
		if let v = AppearanceSetting(rawValue: rawAppearanceSettingString) {
			NSApp.appearance = v.appearance()
		}
	}
	
}

public extension Notification.Name {
	/// Notifies an appearance change
	static let applicationAppearanceChanged = Notification.Name("applicationAppearanceChanged")
}

@MainActor
public enum AppearanceSetting: String {
	case system
	case light
	case dark
	
	public func appearance() -> NSAppearance? {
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

