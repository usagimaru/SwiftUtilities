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
				return item1.constraint(equalToSystemSpacingBelow: item2, multiplier: multiplier)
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

protocol LayoutAnchorAccessor {

	var topAnchor: NSLayoutYAxisAnchor { get }
	var bottomAnchor: NSLayoutYAxisAnchor { get }
	var leadingAnchor: NSLayoutXAxisAnchor { get }
	var trailingAnchor: NSLayoutXAxisAnchor { get }
	var leftAnchor: NSLayoutXAxisAnchor { get }
	var rightAnchor: NSLayoutXAxisAnchor { get }
	var widthAnchor: NSLayoutDimension { get }
	var heightAnchor: NSLayoutDimension { get }
	var centerXAnchor: NSLayoutXAxisAnchor { get }
	var centerYAnchor: NSLayoutYAxisAnchor { get }

}

extension LayoutAnchorAccessor {

	var layout: LayoutProxy<Self> {
		LayoutProxy(owner: self)
	}

}

extension NSView: LayoutAnchorAccessor {}
extension NSLayoutGuide: LayoutAnchorAccessor {}


// MARK: - LayoutProxy

struct LayoutProxy<Owner: LayoutAnchorAccessor> {

	let owner: Owner

	var top: NSLayoutYAxisAnchor { owner.topAnchor }
	var bottom: NSLayoutYAxisAnchor { owner.bottomAnchor }
	var leading: NSLayoutXAxisAnchor { owner.leadingAnchor }
	var trailing: NSLayoutXAxisAnchor { owner.trailingAnchor }
	var left: NSLayoutXAxisAnchor { owner.leftAnchor }
	var right: NSLayoutXAxisAnchor { owner.rightAnchor }
	var width: NSLayoutDimension { owner.widthAnchor }
	var height: NSLayoutDimension { owner.heightAnchor }
	var centerX: NSLayoutXAxisAnchor { owner.centerXAnchor }
	var centerY: NSLayoutYAxisAnchor { owner.centerYAnchor }

	@discardableResult
	func edgeConstraints(operator o: NSLayoutConstraint.CalculationOperator = .equalTo,
						 to item: some LayoutAnchorAccessor,
						 edges: Set<NSLayoutConstraint.Edges> = Set(NSLayoutConstraint.Edges.allCases),
						 constant c: CGFloat = 0,
						 priority p: NSLayoutConstraint.Priority = .required) -> [NSLayoutConstraint]
	{
		var constraints = [NSLayoutConstraint]()

		if !edges.isEmpty {
			(owner as? NSView)?.translatesAutoresizingMaskIntoConstraints = false
		}

		if edges.contains(.top) {
			constraints.append(
				top.constraint(to: item.topAnchor, operator: o, constant: c, priority: p, swapItems: false)
			)
		}
		if edges.contains(.bottom) {
			constraints.append(
				bottom.constraint(to: item.bottomAnchor, operator: o, constant: c, priority: p, swapItems: true)
			)
		}
		if edges.contains(.leading) {
			constraints.append(
				leading.constraint(to: item.leadingAnchor, operator: o, constant: c, priority: p, swapItems: false)
			)
		}
		if edges.contains(.trailing) {
			constraints.append(
				trailing.constraint(to: item.trailingAnchor, operator: o, constant: c, priority: p, swapItems: true)
			)
		}

		return constraints
	}
	
	@discardableResult
	func sizeConstraints(to constant: CGFloat,
						 operator o: NSLayoutConstraint.CalculationOperator = .equalTo,
						 multiplier: CGFloat = 1,
						 priorityWidth: NSLayoutConstraint.Priority = .required,
						 priorityHeight: NSLayoutConstraint.Priority = .required) -> [NSLayoutConstraint]
	{
		[
			width.constraint(to: constant * multiplier, operator: o, priority: priorityWidth),
			height.constraint(to: constant * multiplier, operator: o, priority: priorityHeight),
		]
	}

}

extension NSView {

	func addSubview(_ view: NSView,
					positioned place: NSWindow.OrderingMode? = nil,
					relativeTo otherView: NSView? = nil,
					constraints: @escaping (_ subview: NSView, _ parentView: NSView) -> [NSLayoutConstraint])
	{
		if let place {
			addSubview(view, positioned: place, relativeTo: otherView)
		}
		else {
			addSubview(view)
		}
		view.translatesAutoresizingMaskIntoConstraints = false
		constraints(view, self).activate()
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
