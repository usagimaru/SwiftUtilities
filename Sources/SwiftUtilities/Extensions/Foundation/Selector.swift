//
//  Selector.swift
//
//  Created by usagimaru on 2024/02/23.
//  Copyright © 2024 usagimaru.
//

#if os(macOS)

import Cocoa

public extension Selector {

	@MainActor
	func send(to target: Any? = nil, from sender: Any?) {
		NSApp.sendAction(self, to: target, from: sender)
	}
	
}

#endif
