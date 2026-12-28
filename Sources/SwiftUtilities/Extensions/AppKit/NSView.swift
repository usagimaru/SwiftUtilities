//
//  NSView.swift
//
//  Copyright © 2018 usagimaru. All rights reserved.
//

import Cocoa

// MARK: - Geometry

public extension NSView {
	var origin: NSPoint {
		get {
			frame.origin
		}
		set {
			var r = frame
			r.origin = newValue
			frame = r
		}
	}

	var x: CGFloat {
		get {
			frame.origin.x
		}
		set {
			var r = frame
			r.origin.x = newValue
			frame = r
		}
	}

	var y: CGFloat {
		get {
			frame.origin.y
		}
		set {
			var r = frame
			r.origin.y = newValue
			frame = r
		}
	}

	var size: NSSize {
		get {
			frame.size
		}
		set {
			var r = frame
			r.size = newValue
			frame = r
		}
	}

	var width: CGFloat {
		get {
			frame.size.width
		}
		set {
			var r = frame
			r.size.width = newValue
			frame = r
		}
	}

	var height: CGFloat {
		get {
			frame.size.height
		}
		set {
			var r = frame
			r.size.height = newValue
			frame = r
		}
	}

	var position: CGPoint {
		get {
			let pos = CGPoint(x: frame.midX, y: frame.midY)
			return pos
		}
		set {
			origin = CGPoint(x: newValue.x - width / 2,
			                 y: newValue.y - height / 2)
		}
	}
	
}

public extension NSView {
	
	func mouseLocationInView() -> NSPoint? {
		guard let window else { return nil }
		
		let mouseLocationInWindow = window.mouseLocationOutsideOfEventStream //window.convertPoint(fromScreen: NSEvent.mouseLocation)
		let mouseLocationInView = convert(mouseLocationInWindow, from: nil)
		return mouseLocationInView
	}
	
	func isMousePoint(_ point: NSPoint, fromView: NSView?, in rect: NSRect) -> Bool {
		isMousePoint(convert(point, from: fromView), in: rect)
	}
	
}


// MARK: - Hierarchical

public extension NSView {
	
	var isViewFirstResponder: Bool {
		window?.firstResponder == self
	}
	
	func makeFirstResponder() {
		window?.makeFirstResponder(self)
	}
	

	func allSubviews() -> [NSView] {
		var allSubviews = [self]
		for view in subviews {
			allSubviews.append(contentsOf: view.allSubviews())
		}
		return allSubviews
	}

	/// Returns the nearest ancestor of the type or its subclass
	func superview<T: NSView>(whichIs type: T.Type) -> T? {
		ancestors().lazy.compactMap { $0 as? T }.first
	}

	/// Returns the nearest ancestor of exactly the type
	func superview<T: NSView>(ofExactType type: T.Type) -> T? {
		ancestors().lazy.compactMap { Swift.type(of: $0) == type ? $0 as? T : nil }.first
	}

	private func ancestors() -> some Sequence<NSView> {
		sequence(first: self, next: \.superview).dropFirst()
	}

	func insertSubview(_ view: NSView, atIndex: Int) {
		let subviews = subviews
		let index = max(atIndex, 0)

		if index < subviews.count {
			let theView = subviews[index]
			addSubview(view, positioned: .below, relativeTo: theView)
		} else {
			addSubview(view)
		}
	}

	/// Returns whether the view is a descendant of targetView
	func isChildOf(targetView: NSView) -> Bool {
		if let superview = superview {
			if superview == targetView {
				return true
			} else {
				return superview.isChildOf(targetView: targetView)
			}
		}

		return false
	}
}


// MARK: - Appearance

public extension NSView {

	var isViewDarkMode: Bool {
		effectiveAppearance.bestMatch(from: [.aqua, .darkAqua]) == .darkAqua
	}
	
	var windowBackingScaleFactor: CGFloat {
		// Naming it `backingScaleFactor` somehow makes magnification apply, so avoid that property name
		window?.backingScaleFactor ?? 1.0
	}
	
	func setBorder(_ color: NSColor?, width: CGFloat = 1) {
		wantsLayer = true
		layer?.borderWidth = width
		layer?.borderColor = color?.cgColor
	}
	
	func setShadow(color: NSColor,
				   blurRadius: CGFloat,
				   offsetX: CGFloat = 0,
				   offsetY: CGFloat = 0) {
		let shadow = NSShadow()
		shadow.shadowColor = color
		shadow.shadowOffset = NSSize(width: offsetX, height: offsetY)
		shadow.shadowBlurRadius = blurRadius
		self.shadow = shadow
	}
	
}
