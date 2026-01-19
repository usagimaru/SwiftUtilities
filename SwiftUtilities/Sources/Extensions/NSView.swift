//
//  NSView.swift
//
//  Copyright © 2018 usagimaru. All rights reserved.
//

import Cocoa

// MARK: - Geometry

@objc extension NSView {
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

extension NSView {
	
	func mouseLocationInView() -> NSPoint? {
		guard let window else { return nil }
		
		let mouseLocationInWindow = window.mouseLocationOutsideOfEventStream //window.convertPoint(fromScreen: NSEvent.mouseLocation)
		let mouseLocationInView = convert(mouseLocationInWindow, from: nil)
		return mouseLocationInView
	}
	
	func isMousePoint(_ point: NSPoint, fromView: NSView?, in rect: NSRect) -> Bool {
		if fromView == self {
			return isMousePoint(point, in: rect)
		}
		return isMousePoint(convert(point, from: fromView), in: rect)
	}
	
}


// MARK: - Hierarchical

@objc extension NSView {
	
	var isFirstResponder: Bool {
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

	/// ヒエラルキーの先祖に parentViewClass がいればそれを返す
	@nonobjc func superview<T: NSView>(whichIs parentViewClass: T.Type) -> T? {
		func check(_ theView: NSView?) -> NSView? {
			if let superview = theView?.superview {
				if superview.isKind(of: parentViewClass) {
					return superview
				}
				return check(superview)
			}
			return nil
		}

		return check(self) as? T
	}

	func insertSubview(_ view: NSView, atIndex: Int) {
		let subviews = subviews

		if atIndex < subviews.count {
			let theView = subviews[atIndex]
			addSubview(view, positioned: .below, relativeTo: theView)
		} else {
			addSubview(view)
		}
	}

	/// targetView の子ビューに含まれるかを返す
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

	/// targetClass にマッチする親ビューを探して返す
	func searchParent(targetClass: AnyClass) -> NSView? {
		if let superview = superview {
			if type(of: superview) == targetClass {
				return self.superview
			} else {
				return superview.searchParent(targetClass: targetClass)
			}
		}

		return nil
	}
}


// MARK: - Appearance

@objc extension NSView {
	
	@IBInspectable var toolTipLocalizable: String {
		get {
			self.toolTipLocalizable
		}
		set {
			toolTip = NSLocalizedString(newValue, comment: newValue)
		}
	}

//	@IBInspectable var backgroundColor: NSColor? {
//		get {
//			guard let layer = layer, let backgroundColor = layer.backgroundColor else { return nil }
//			return NSColor(cgColor: backgroundColor)
//		}
//
//		set {
//			wantsLayer = true
//			layer?.backgroundColor = newValue?.cgColor
//		}
//	}

	var isDarkMode: Bool {
		if #available(macOS 10.14, *) {
			if effectiveAppearance.name == .darkAqua {
				return true
			}
		}
		return false
	}
	
	var windowBackingScaleFactor: CGFloat {
		// `backingScaleFactor` だとなぜか magnification が反映されてしまうので、プロパティ名にはその名前を避ける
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


// MARK: - Auto Layout

@objc extension NSView {
	
	@discardableResult
	func activateConstraints(equalTo view: NSView, top: Bool = false, bottom: Bool = false, leading: Bool = false, trailing: Bool = false, constant c: CGFloat = 0, priority: NSLayoutConstraint.Priority = .required) -> [NSLayoutConstraint]? {
		if !top && !bottom && !leading && !trailing {
			return nil
		}
		
		var cs = [NSLayoutConstraint]()
		
		translatesAutoresizingMaskIntoConstraints = false
		
		if top {
			let constraint = topAnchor.constraint(equalTo: view.topAnchor, constant: c)
			constraint.priority = priority
			constraint.isActive = true
			cs.append(constraint)
		}
		if bottom {
			let constraint = view.bottomAnchor.constraint(equalTo: bottomAnchor, constant: c)
			constraint.priority = priority
			constraint.isActive = true
			cs.append(constraint)
		}
		if leading {
			let constraint = leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: c)
			constraint.priority = priority
			constraint.isActive = true
			cs.append(constraint)
		}
		if trailing {
			let constraint = view.trailingAnchor.constraint(equalTo: trailingAnchor, constant: c)
			constraint.priority = priority
			constraint.isActive = true
			cs.append(constraint)
		}
		
		return cs
	}
	
	@discardableResult
	func activateConstraints(equalToSystemSpacing view: NSView, top: Bool = false, bottom: Bool = false, leading: Bool = false, trailing: Bool = false, priority: NSLayoutConstraint.Priority = .required) -> [NSLayoutConstraint]? {
		if !top && !bottom && !leading && !trailing {
			return nil
		}
		
		var cs = [NSLayoutConstraint]()
		
		translatesAutoresizingMaskIntoConstraints = false
		
		if top {
			let constraint = topAnchor.constraint(equalToSystemSpacingBelow: view.topAnchor, multiplier: 1)
			constraint.priority = priority
			constraint.isActive = true
			cs.append(constraint)
		}
		if bottom {
			let constraint = view.bottomAnchor.constraint(equalToSystemSpacingBelow: bottomAnchor, multiplier: 1)
			constraint.priority = priority
			constraint.isActive = true
			cs.append(constraint)
		}
		if leading {
			let constraint = leadingAnchor.constraint(equalToSystemSpacingAfter: view.leadingAnchor, multiplier: 1)
			constraint.priority = priority
			constraint.isActive = true
			cs.append(constraint)
		}
		if trailing {
			let constraint = view.trailingAnchor.constraint(equalToSystemSpacingAfter: trailingAnchor, multiplier: 1)
			constraint.priority = priority
			constraint.isActive = true
			cs.append(constraint)
		}
		
		return cs
	}
	
	@discardableResult
	func activateVerticalConstraints(equalTo view: NSView, constant c: CGFloat = 0, priority: NSLayoutConstraint.Priority = .required) -> [NSLayoutConstraint] {
		translatesAutoresizingMaskIntoConstraints = false
		let t = topAnchor.constraint(equalTo: view.topAnchor, constant: c)
		let b = view.bottomAnchor.constraint(equalTo: bottomAnchor, constant: c)
		
		t.priority = priority
		b.priority = priority
		
		t.isActive = true
		b.isActive = true
		
		return [t, b]
	}
	
	@discardableResult
	func activateVerticalConstraints(equalToSystemSpacing view: NSView, priority: NSLayoutConstraint.Priority = .required) -> [NSLayoutConstraint] {
		translatesAutoresizingMaskIntoConstraints = false
		let t = topAnchor.constraint(equalToSystemSpacingBelow: view.topAnchor, multiplier: 1)
		let b = view.bottomAnchor.constraint(equalToSystemSpacingBelow: bottomAnchor, multiplier: 1)
		
		t.priority = priority
		b.priority = priority
		
		t.isActive = true
		b.isActive = true
		
		return [t, b]
	}
	
	@discardableResult
	func activateHorizontalConstraints(equalTo view: NSView, constant c: CGFloat = 0, priority: NSLayoutConstraint.Priority = .required) -> [NSLayoutConstraint] {
		translatesAutoresizingMaskIntoConstraints = false
		let l = leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: c)
		let t = view.trailingAnchor.constraint(equalTo: trailingAnchor, constant: c)
		
		l.priority = priority
		t.priority = priority
		
		l.isActive = true
		t.isActive = true
		
		return [l, t]
	}
	
	@discardableResult
	func activateHorizontalConstraints(equalToSystemSpacing view: NSView, priority: NSLayoutConstraint.Priority = .required) -> [NSLayoutConstraint] {
		translatesAutoresizingMaskIntoConstraints = false
		let l = leadingAnchor.constraint(equalToSystemSpacingAfter: view.leadingAnchor, multiplier: 1)
		let t = view.trailingAnchor.constraint(equalToSystemSpacingAfter: trailingAnchor, multiplier: 1)
		
		l.priority = priority
		t.priority = priority
		
		l.isActive = true
		t.isActive = true
		
		return [l, t]
	}
	
	@discardableResult
	func activateWidthConstraints(equalTo view: NSView?, constant c: CGFloat, multiplier: CGFloat = 1, priority: NSLayoutConstraint.Priority = .required) -> NSLayoutConstraint {
		translatesAutoresizingMaskIntoConstraints = false
		
		let constraint: NSLayoutConstraint
		if let view {
			constraint = widthAnchor.constraint(equalTo: view.widthAnchor, multiplier: multiplier, constant: c)
		}
		else {
			constraint = widthAnchor.constraint(equalToConstant: c * multiplier)
		}
		constraint.priority = priority
		constraint.isActive = true
		
		return constraint
	}
	
	@discardableResult
	func activateHeightConstraints(equalTo view: NSView?, constant c: CGFloat, multiplier: CGFloat = 1, priority: NSLayoutConstraint.Priority = .required) -> NSLayoutConstraint {
		translatesAutoresizingMaskIntoConstraints = false
		
		let constraint: NSLayoutConstraint
		if let view {
			constraint = heightAnchor.constraint(equalTo: view.heightAnchor, multiplier: multiplier, constant: c)
		}
		else {
			constraint = heightAnchor.constraint(equalToConstant: c * multiplier)
		}
		constraint.priority = priority
		constraint.isActive = true
		
		return constraint
	}
	
	@discardableResult
	func addConstraints(withVisualFormat format: String,
						options opts: NSLayoutConstraint.FormatOptions = [],
						metrics: [String: NSNumber]?,
						views: [String: Any]) -> [NSLayoutConstraint]
	{
		translatesAutoresizingMaskIntoConstraints = false
		let constraints = NSLayoutConstraint.constraints(withVisualFormat: format,
														 options: opts,
														 metrics: metrics,
														 views: views)
		addConstraints(constraints)
		return constraints
	}
	
	@discardableResult
	func addSizeConstraints(size: NSSize,
							relationW: NSLayoutConstraint.Relation = .equal,
							relationH: NSLayoutConstraint.Relation = .equal,
							priorityW: NSLayoutConstraint.Priority = .defaultHigh,
							priorityH: NSLayoutConstraint.Priority = .defaultHigh,
							identifierW: String? = nil,
							identifierH: String? = nil) -> [NSLayoutConstraint]
	{
		var cs = [NSLayoutConstraint]()
		cs.append(
			addWidthConstraint(width: size.width, relation: relationW, priority: priorityW, identifier: identifierW)
		)
		cs.append(
			addHeightConstraint(height: size.height, relation: relationH, priority: priorityH, identifier: identifierH)
		)
		return cs
	}
	
	@discardableResult
	func addWidthConstraint(width: CGFloat,
							relation: NSLayoutConstraint.Relation = .equal,
							priority: NSLayoutConstraint.Priority = .defaultHigh,
							identifier: String? = nil) -> NSLayoutConstraint
	{
		let constraint = NSLayoutConstraint(item: self,
											attribute: .width,
											relatedBy: relation,
											toItem: nil,
											attribute: .notAnAttribute,
											multiplier: 1,
											constant: width)
		constraint.priority = priority
		constraint.identifier = identifier
		addConstraint(constraint)
		
		return constraint
	}
	
	@discardableResult
	func addHeightConstraint(height: CGFloat,
							 relation: NSLayoutConstraint.Relation = .equal,
							 priority: NSLayoutConstraint.Priority = .defaultHigh,
							 identifier: String? = nil) -> NSLayoutConstraint
	{
		let constraint = NSLayoutConstraint(item: self,
											attribute: .height,
											relatedBy: relation,
											toItem: nil,
											attribute: .notAnAttribute,
											multiplier: 1,
											constant: height)
		constraint.priority = priority
		constraint.identifier = identifier
		addConstraint(constraint)
		
		return constraint
	}
	
	func removeConstraint(with identifier: String) {
		removeConstraints(with: [identifier])
	}
	
	func removeConstraints(with identifiers: [String]) {
		let targetConstraints = constraints.filter {
			if let identifier = $0.identifier {
				return identifiers.contains(identifier)
			}
			return false
		}
		
		removeConstraints(targetConstraints)
	}
}
