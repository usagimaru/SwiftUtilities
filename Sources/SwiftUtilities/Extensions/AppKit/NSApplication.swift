//
//  NSApplication.swift
//
//  Created by usagimaru on 2024/03/19.
//  Copyright © usagimaru
//

import Cocoa

public extension NSApplication {
	
	// https://gist.github.com/stephancasas/7580e4970503970390c903ec16edc109
	
	/// Returns a description of the `NSResponder` responder chain starting from the first responder.
	var responderChainDebugDescription: String {
#if DEBUG
		(self as AnyObject).perform(
			NSSelectorFromString("_eventFirstResponderChainDescription")
		).takeUnretainedValue() as? String ?? "<Description Unavailable>"
#else
		""
#endif
	}
	
}
