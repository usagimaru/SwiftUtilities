//
//  NSWorkspace.swift
//
//  Created by usagimaru on 2023/07/22.
//

import Cocoa

public extension NSWorkspace {
	
	/// Returns the state of the accessibility option that shows toolbar button shapes
	var accessibilityDisplayShouldShowToolbarButtonShapes_: Bool {
		// Get the current flag
		// The property of NSSWorkspaceAccessibilityDisplay "accessoryDisplayShouldShowToolbarButtonShapes" is private on macOS 13.
		if let flag = NSWorkspace.shared.value(forKey: "accessibilityDisplayShouldShowToolbarButtonShapes") as? Bool {
			return flag
		}
		return false
	}
	
}
