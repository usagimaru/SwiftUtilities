//
//  AutoLayoutUtilities.swift
//
//  Created by usagimaru on 2026/01/21.
//
//  Utilities for Auto Layout

import Cocoa

extension NSLayoutXAxisAnchor {
	
	@discardableResult
	func constraint(to another: NSLayoutXAxisAnchor,
					operator: NSLayoutConstraint.CalculationOperator = .equalTo,
					constant: CGFloat = 0,
					priority: NSLayoutConstraint.Priority = .required,
					swapItems: Bool = false) -> NSLayoutConstraint
	{
		let item1 = swapItems ? another : self
		let item2 = swapItems ? self : another
		
		switch `operator` {
			case .equalTo:
				return item1.constraint(equalTo: item2, constant: constant)
					.priority(priority)
				
			case .greaterThanOrEqualTo:
				return item1.constraint(greaterThanOrEqualTo: item2, constant: constant)
					.priority(priority)
				
			case .lessThanOrEqualTo:
				return item1.constraint(lessThanOrEqualTo: item2, constant: constant)
					.priority(priority)
		}
	}
	
	@discardableResult
	func systemConstraint(to another: NSLayoutXAxisAnchor,
						  operator: NSLayoutConstraint.CalculationOperator = .equalTo,
						  multiplier: CGFloat = 1,
						  priority: NSLayoutConstraint.Priority = .required,
						  swapItems: Bool = false) -> NSLayoutConstraint
	{
		let item1 = swapItems ? another : self
		let item2 = swapItems ? self : another
		
		switch `operator` {
			case .equalTo:
				return item1.constraint(equalToSystemSpacingAfter: item2, multiplier: multiplier)
					.priority(priority)
				
			case .greaterThanOrEqualTo:
				return item1.constraint(greaterThanOrEqualToSystemSpacingAfter: item2, multiplier: multiplier)
					.priority(priority)
				
			case .lessThanOrEqualTo:
				return item1.constraint(lessThanOrEqualToSystemSpacingAfter: item2, multiplier: multiplier)
					.priority(priority)
		}
	}
	
}

extension NSLayoutYAxisAnchor {
	
	@discardableResult
	func constraint(to another: NSLayoutYAxisAnchor,
					operator: NSLayoutConstraint.CalculationOperator = .equalTo,
					constant: CGFloat = 0,
					priority: NSLayoutConstraint.Priority = .required,
					swapItems: Bool = false) -> NSLayoutConstraint
	{
		let item1 = swapItems ? another : self
		let item2 = swapItems ? self : another
		
		switch `operator` {
			case .equalTo:
				return item1.constraint(equalTo: item2, constant: constant)
					.priority(priority)
			
			case .greaterThanOrEqualTo:
				return item1.constraint(greaterThanOrEqualTo: item2, constant: constant)
					.priority(priority)
				
			case .lessThanOrEqualTo:
				return item1.constraint(lessThanOrEqualTo: item2, constant: constant)
					.priority(priority)
		}
	}
	
	@discardableResult
	func systemConstraint(to another: NSLayoutYAxisAnchor,
						  operator: NSLayoutConstraint.CalculationOperator = .equalTo,
						  multiplier: CGFloat = 1,
						  priority: NSLayoutConstraint.Priority = .required,
						  swapItems: Bool = false) -> NSLayoutConstraint
	{
		let item1 = swapItems ? another : self
		let item2 = swapItems ? self : another
		
		switch `operator` {
			case .equalTo:
				return item2.constraint(equalToSystemSpacingBelow: item2, multiplier: multiplier)
					.priority(priority)
			
			case .greaterThanOrEqualTo:
				return item1.constraint(greaterThanOrEqualToSystemSpacingBelow: item2, multiplier: multiplier)
					.priority(priority)
			
			case .lessThanOrEqualTo:
				return item1.constraint(lessThanOrEqualToSystemSpacingBelow: item2, multiplier: multiplier)
					.priority(priority)
		}
	}
	
}

extension NSLayoutDimension {
	
	@discardableResult
	func constraint(to another: NSLayoutDimension,
					operator: NSLayoutConstraint.CalculationOperator = .equalTo,
					constant: CGFloat = 0,
					multiplier: CGFloat = 1,
					priority: NSLayoutConstraint.Priority = .required,
					swapItems: Bool = false) -> NSLayoutConstraint
	{
		let item1 = swapItems ? another : self
		let item2 = swapItems ? self : another
		
		switch `operator` {
			case .equalTo:
				return item1.constraint(equalTo: item2, multiplier: multiplier, constant: constant)
					.priority(priority)
				
			case .greaterThanOrEqualTo:
				return item1.constraint(greaterThanOrEqualTo: item2, multiplier: multiplier, constant: constant)
					.priority(priority)
			
			case .lessThanOrEqualTo:
				return item1.constraint(lessThanOrEqualTo: item2, multiplier: multiplier, constant: constant)
					.priority(priority)
		}
	}
	
	@discardableResult
	func constraint(to constant: CGFloat,
					operator: NSLayoutConstraint.CalculationOperator = .equalTo,
					priority: NSLayoutConstraint.Priority = .required) -> NSLayoutConstraint
	{
		switch `operator` {
			case .equalTo:
				return constraint(equalToConstant: constant)
					.priority(priority)
				
			case .greaterThanOrEqualTo:
				return constraint(greaterThanOrEqualToConstant: constant)
					.priority(priority)
				
			case .lessThanOrEqualTo:
				return constraint(lessThanOrEqualToConstant: constant)
					.priority(priority)
		}
	}
	
}

extension NSLayoutConstraint {
	
	enum CalculationOperator {
		case equalTo
		case greaterThanOrEqualTo
		case lessThanOrEqualTo
	}
	
	enum Edges: CaseIterable {
		case top
		case bottom
		case leading
		case trailing
	}
	
	@discardableResult
	func constant(_ value: CGFloat) -> NSLayoutConstraint {
		constant = value
		return self
	}
	
	@discardableResult
	func priority(_ value: NSLayoutConstraint.Priority) -> NSLayoutConstraint {
		priority = value
		return self
	}
	
	@discardableResult
	func activate(with flag: Bool = true) -> NSLayoutConstraint {
		isActive = flag
		return self
	}
	
	@discardableResult
	func activated() -> NSLayoutConstraint {
		isActive = true
		return self
	}
	
	@discardableResult
	func deactivated() -> NSLayoutConstraint {
		isActive = false
		return self
	}
	
}

extension Array<NSLayoutConstraint> {
	
	@discardableResult
	func activate() -> Self {
		NSLayoutConstraint.activate(self)
		return self
	}
	
	@discardableResult
	func deactivate() -> Self {
		NSLayoutConstraint.deactivate(self)
		return self
	}
	
}

protocol LayoutAnchorAccessor<Target> {
	
	associatedtype Target
	
	var layoutTop: NSLayoutYAxisAnchor { get }
	var layoutBottom: NSLayoutYAxisAnchor { get }
	var layoutLeading: NSLayoutXAxisAnchor { get }
	var layoutTrailing: NSLayoutXAxisAnchor { get }
	var layoutLeft: NSLayoutXAxisAnchor { get }
	var layoutRight: NSLayoutXAxisAnchor { get }
	var layoutWidth: NSLayoutDimension { get }
	var layoutHeight: NSLayoutDimension { get }
	var layoutCenterX: NSLayoutXAxisAnchor { get }
	var layoutCenterY: NSLayoutYAxisAnchor { get }
	
}

extension LayoutAnchorAccessor {
	
	@discardableResult
	func edgeConstraints<Target: NSView>(operator o: NSLayoutConstraint.CalculationOperator = .equalTo,
										 to item: Target,
										 edges: Set<NSLayoutConstraint.Edges> = Set(NSLayoutConstraint.Edges.allCases),
										 constant c: CGFloat = 0,
										 priority p: NSLayoutConstraint.Priority = .required) -> [NSLayoutConstraint]
	{
		var constraints = [NSLayoutConstraint]()
		
		if !edges.isEmpty {
			(self as? Target)?.translatesAutoresizingMaskIntoConstraints = false
		}
		
		if edges.contains(.top) {
			constraints.append(
				layoutTop.constraint(to: item.layoutTop, operator: o, constant: c, priority: p, swapItems: false)
			)
		}
		if edges.contains(.bottom) {
			constraints.append(
				layoutBottom.constraint(to: item.layoutBottom, operator: o, constant: c, priority: p, swapItems: true)
			)
		}
		if edges.contains(.leading) {
			constraints.append(
				layoutLeading.constraint(to: item.layoutLeading, operator: o, constant: c, priority: p, swapItems: false)
			)
		}
		if edges.contains(.trailing) {
			constraints.append(
				layoutTrailing.constraint(to: item.layoutTrailing, operator: o, constant: c, priority: p, swapItems: true)
			)
		}
		
		return constraints
	}
	
	@discardableResult
	func activateEdgeConstraints<Target: NSView>(operator o: NSLayoutConstraint.CalculationOperator = .equalTo,
												 to item: Target,
												 edges: Set<NSLayoutConstraint.Edges> = Set(NSLayoutConstraint.Edges.allCases),
												 constant c: CGFloat = 0,
												 priority p: NSLayoutConstraint.Priority = .required) -> [NSLayoutConstraint]
	{
		edgeConstraints(operator: o, to: item, edges: edges, constant: c, priority: p)
			.activate()
	}
	
}

extension NSView: LayoutAnchorAccessor {
	
	typealias Target = NSView
	
	var layoutTop: NSLayoutYAxisAnchor {
		topAnchor
	}
	
	var layoutBottom: NSLayoutYAxisAnchor {
		bottomAnchor
	}
	
	var layoutLeading: NSLayoutXAxisAnchor {
		leadingAnchor
	}
	
	var layoutTrailing: NSLayoutXAxisAnchor {
		trailingAnchor
	}
	
	var layoutLeft: NSLayoutXAxisAnchor {
		leftAnchor
	}
	
	var layoutRight: NSLayoutXAxisAnchor {
		rightAnchor
	}
	
	var layoutWidth: NSLayoutDimension {
		widthAnchor
	}
	
	var layoutHeight: NSLayoutDimension {
		heightAnchor
	}
	
	var layoutCenterX: NSLayoutXAxisAnchor {
		centerXAnchor
	}
	
	var layoutCenterY: NSLayoutYAxisAnchor {
		centerYAnchor
	}
	
	func addSubview(_ view: NSView, constraintsBuilderToActivate: @escaping (_ subview: NSView, _ parentView: NSView) -> [NSLayoutConstraint]) {
		addSubview(view)
		view.translatesAutoresizingMaskIntoConstraints = false
		constraintsBuilderToActivate(view, self).activate()
	}
	
}

extension NSLayoutGuide {
	
	typealias Target = NSLayoutGuide
	
	var layoutTop: NSLayoutYAxisAnchor {
		topAnchor
	}
	
	var layoutBottom: NSLayoutYAxisAnchor {
		bottomAnchor
	}
	
	var layoutLeading: NSLayoutXAxisAnchor {
		leadingAnchor
	}
	
	var layoutTrailing: NSLayoutXAxisAnchor {
		trailingAnchor
	}
	
	var layoutLeft: NSLayoutXAxisAnchor {
		leftAnchor
	}
	
	var layoutRight: NSLayoutXAxisAnchor {
		rightAnchor
	}
	
	var layoutWidth: NSLayoutDimension {
		widthAnchor
	}
	
	var layoutHeight: NSLayoutDimension {
		heightAnchor
	}
	
	var layoutCenterX: NSLayoutXAxisAnchor {
		centerXAnchor
	}
	
	var layoutCenterY: NSLayoutYAxisAnchor {
		centerYAnchor
	}
	
}

extension NSView {
	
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
