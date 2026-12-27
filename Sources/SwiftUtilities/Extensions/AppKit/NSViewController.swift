//
//  NSViewController.swift
//
//  Created by usagimaru on 2023/11/13.
//  Copyright © 2023 usagimaru.
//

import Cocoa

public extension NSViewController {
	
	var window: NSWindow? {
		view.window
	}
	
	var windowController: NSWindowController? {
		window?.windowController
	}
	
}
