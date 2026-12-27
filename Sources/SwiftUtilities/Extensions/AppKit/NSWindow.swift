//
//  NSWindow.swift
//
//  Created by usagimaru on 2024/02/11.
//  Copyright © 2024 usagimaru.
//

import Cocoa

public extension NSWindow {
	
	func resizeToStandardFrame(animated: Bool) {
		let defaultFrame = screen?.visibleFrame ?? frame
		if let delegate, let frame = delegate.windowWillUseStandardFrame?(self, defaultFrame: defaultFrame) {
			setFrame(frame, display: false, animate: animated)
		}
	}
	
	var toolbarHeight: CGFloat {
		contentView?.safeAreaInsets.top ?? 0
	}
	
}
