//
//  CGGeometry.swift
//
//  Copyright © 2019 usagimaru. All rights reserved.
//

import CoreGraphics

public extension CGPoint {
	
	init(_ x: CGFloat = 0, _ y: CGFloat = 0) {
		self.init(x: x, y: y)
	}

	init(builder: () -> CGPoint) {
		let p = builder()
		self.init(x: p.x, y: p.y)
	}
	
	
	// MARK: -
	
	mutating func edit(_ editorX: () -> CGFloat?, _ editorY: () -> CGFloat?) {
		if let v = editorX() {
			x = v
		}
		if let v = editorY() {
			y = v
		}
	}
	
	
	// MARK: -
	
	static func + (lhs: CGPoint, rhs: CGPoint) -> CGPoint {
		CGPoint(x: lhs.x + rhs.x, y: lhs.y + rhs.y)
	}
	
	static func - (lhs: CGPoint, rhs: CGPoint) -> CGPoint {
		CGPoint(x: lhs.x - rhs.x, y: lhs.y - rhs.y)
	}
	
	static func * (lhs: CGPoint, rhs: CGPoint) -> CGPoint {
		CGPoint(x: lhs.x * rhs.x, y: lhs.y * rhs.y)
	}
	
	static func / (lhs: CGPoint, rhs: CGPoint) -> CGPoint {
		CGPoint(x: lhs.x / rhs.x, y: lhs.y / rhs.y)
	}
	
	
	// MARK: -
	
	@discardableResult
	mutating func add(x: CGFloat, y: CGFloat) -> CGPoint {
		self.x += x
		self.y += y
		return self
	}
	
	@discardableResult
	mutating func round() -> CGPoint {
		x = Darwin.round(x)
		y = Darwin.round(y)
		return self
	}

	@discardableResult
	mutating func ceil() -> CGPoint {
		x = Darwin.ceil(x)
		y = Darwin.ceil(y)
		return self
	}

	@discardableResult
	mutating func floor() -> CGPoint {
		x = Darwin.floor(x)
		y = Darwin.floor(y)
		return self
	}
	
	func added(x: CGFloat, y: CGFloat) -> CGPoint {
		var p = self
		return p.add(x: x, y: y)
	}
	
	func rounded() -> CGPoint {
		var p = self
		return p.round()
	}
	
	func ceiled() -> CGPoint {
		var p = self
		return p.ceil()
	}
	
	func floored() -> CGPoint {
		var p = self
		return p.floor()
	}
	
	func distance(to location: CGPoint) -> CGFloat {
		// Equivalent to `sqrt(pow(location.x - x, 2) + pow(location.y - y, 2))`.
		// Squaring very large or small values overflows or underflows, so use hypot, which avoids the intermediate squares.
		hypot(location.x - x, location.y - y)
	}
	
	/// Returns the angle to the location in radians
	func angle(to location: CGPoint) -> CGFloat {
		atan2(location.y - y, location.x - x)
	}
	
	/// Flips the Y coordinate system (e.g. Cocoa coordinates ↔ top-left origin coordinates)
	func flippedVertically(containerHeight: CGFloat) -> CGPoint {
		CGPoint(x: x, y: containerHeight - y)
	}
	
}

public extension CGSize {
	
	init(_ width: CGFloat = 0, _ height: CGFloat = 0) {
		self.init(width: width, height: height)
	}

	init(builder: () -> CGSize) {
		let s = builder()
		self.init(width: s.width, height: s.height)
	}
	
	
	// MARK: -
	
	mutating func edit(_ editorW: () -> CGFloat?, _ editorH: () -> CGFloat?) {
		if let v = editorW() {
			width = v
		}
		if let v = editorH() {
			height = v
		}
	}
	
	
	// MARK: -
	
	static func + (lhs: CGSize, rhs: CGSize) -> CGSize {
		CGSize(width: lhs.width + rhs.width, height: lhs.height + rhs.height)
	}
	
	static func - (lhs: CGSize, rhs: CGSize) -> CGSize {
		CGSize(width: lhs.width - rhs.width, height: lhs.height - rhs.height)
	}
	
	static func * (lhs: CGSize, rhs: CGSize) -> CGSize {
		CGSize(width: lhs.width * rhs.width, height: lhs.height * rhs.height)
	}
	
	static func / (lhs: CGSize, rhs: CGSize) -> CGSize {
		CGSize(width: lhs.width / rhs.width, height: lhs.height / rhs.height)
	}
	
	
	// MARK: -
	
	@discardableResult
	mutating func round() -> CGSize {
		width = Darwin.round(width)
		height = Darwin.round(height)
		return self
	}
	
	@discardableResult
	mutating func ceil() -> CGSize {
		width = Darwin.ceil(width)
		height = Darwin.ceil(height)
		return self
	}
	
	@discardableResult
	mutating func floor() -> CGSize {
		width = Darwin.floor(width)
		height = Darwin.floor(height)
		return self
	}
	
	@discardableResult
	mutating func absolute() -> CGSize {
		width = Swift.abs(width)
		height = Swift.abs(height)
		return self
	}
	
	@discardableResult
	mutating func add(width: CGFloat, height: CGFloat) -> CGSize {
		self.width += width
		self.height += height
		return self
	}
	
	@discardableResult
	mutating func multiply(_ scale: CGFloat) -> CGSize {
		width *= scale
		height *= scale
		return self
	}
	
	@discardableResult
	mutating func divide(_ scale: CGFloat) -> CGSize {
		width /= scale
		height /= scale
		return self
	}
	
	func rounded() -> CGSize {
		var s = self
		return s.round()
	}
	
	func ceiled() -> CGSize {
		var s = self
		return s.ceil()
	}
	
	func floored() -> CGSize {
		var s = self
		return s.floor()
	}
	
	func absoluted() -> CGSize {
		var s = self
		return s.absolute()
	}
	
	func added(width: CGFloat, height: CGFloat) -> CGSize {
		var s = self
		return s.add(width: width, height: height)
	}
	
	func multiplied(_ scale: CGFloat) -> CGSize {
		var s = self
		return s.multiply(scale)
	}
	
	func divided(_ scale: CGFloat) -> CGSize {
		var s = self
		return s.divide(scale)
	}
	
	@discardableResult
	mutating func inset(_ dx: CGFloat, _ dy: CGFloat) -> CGSize {
		add(width: -dx * 2, height: -dy * 2)
	}

	func insetBy(dx: CGFloat, dy: CGFloat) -> CGSize {
		var s = self
		return s.inset(dx, dy)
	}
	
	func halved() -> CGSize {
		multiplied(0.5)
	}
	
	var smallerSide: CGFloat {
		min(width, height)
	}
	
	var largerSide: CGFloat {
		max(width, height)
	}
}

public extension CGRect {
	
	init(builder: () -> CGRect) {
		let r = builder()
		self.init(origin: r.origin, size: r.size)
	}
	
	init(origin: () -> CGPoint, size: () -> CGSize) {
		self.init(origin: origin(), size: size())
	}
	
	init(origin: () -> CGPoint, size: (_ origin: CGPoint) -> CGSize) {
		let origin = origin()
		self.init(origin: origin, size: size(origin))
	}
	
	init(size: () -> CGSize, origin: (_ size: CGSize) -> CGPoint) {
		let size = size()
		self.init(origin: origin(size), size: size)
	}
	
	
	// MARK: -
	
	@discardableResult
	mutating func editX(_ editor: (_ rect: CGRect) -> CGFloat?) -> CGRect {
		if let v = editor(self) {
			self.origin.x = v
		}
		return self
	}
	
	@discardableResult
	mutating func editY(_ editor: (_ rect: CGRect) -> CGFloat?) -> CGRect {
		if let v = editor(self) {
			self.origin.y = v
		}
		return self
	}
	
	@discardableResult
	mutating func editWidth(_ editor: (_ rect: CGRect) -> CGFloat?) -> CGRect {
		if let v = editor(self) {
			self.size.width = v
		}
		return self
	}
	
	@discardableResult
	mutating func editHeight(_ editor: (_ rect: CGRect) -> CGFloat?) -> CGRect {
		if let v = editor(self) {
			self.size.height = v
		}
		return self
	}
	
	@discardableResult
	mutating func editOrigin(_ editor: (_ rect: CGRect) -> CGPoint?) -> CGRect {
		if let v = editor(self) {
			self.origin = v
		}
		return self
	}
	
	@discardableResult
	mutating func editSize(_ editor: (_ rect: CGRect) -> CGSize?) -> CGRect {
		if let v = editor(self) {
			self.size = v
		}
		return self
	}
	
	
	// MARK: -
	
	@discardableResult
	mutating func round() -> CGRect {
		alignEdges { Darwin.round($0) }
	}
	
	@discardableResult
	mutating func ceil() -> CGRect {
		alignEdges { Darwin.ceil($0) }
	}

	@discardableResult
	mutating func floor() -> CGRect {
		alignEdges { Darwin.floor($0) }
	}

	/// Rounds each edge so that the far edges do not drift
	private mutating func alignEdges(_ align: (CGFloat) -> CGFloat) -> CGRect {
		guard !isNull, !isInfinite else { return self }

		let minX = align(origin.x)
		let minY = align(origin.y)
		let maxX = align(origin.x + size.width)
		let maxY = align(origin.y + size.height)
		self = CGRect(x: minX, y: minY, width: maxX - minX, height: maxY - minY)
		return self
	}
	
	func rounded() -> CGRect {
		var r = self
		return r.round()
	}
	
	func ceiled() -> CGRect {
		var r = self
		return r.ceil()
	}
	
	func floored() -> CGRect {
		var r = self
		return r.floor()
	}
	
	var center: CGPoint {
		CGPoint(x: midX, y: midY)
	}
	
	var edges: CGRectEdges {
		CGRectEdges(rect: self)
	}
	
	func insetBy(_ d: CGFloat) -> Self {
		insetBy(dx: d, dy: d)
	}
	
	func offsetBy(_ d: CGFloat) -> Self {
		offsetBy(dx: d, dy: d)
	}
	
	/// Flips the Y coordinate system (e.g. Cocoa coordinates ↔ top-left origin coordinates)
	func flippedVertically(containerHeight: CGFloat) -> Self {
		CGRect(x: origin.x,
			   y: containerHeight - origin.y - height,
			   width: width,
			   height: height)
	}
}

public struct CGRectEdges: Sendable, Hashable {
	public var minX: CGFloat
	public var minY: CGFloat
	public var maxX: CGFloat
	public var maxY: CGFloat
	
	public init(minX: CGFloat, minY: CGFloat, maxX: CGFloat, maxY: CGFloat) {
		self.minX = minX
		self.minY = minY
		self.maxX = maxX
		self.maxY = maxY
	}
	
	public init(rect: CGRect) {
		minX = rect.minX
		minY = rect.minY
		maxX = rect.maxX
		maxY = rect.maxY
	}
	
	public func rect() -> CGRect {
		CGRect(x: minX,
			   y: minY,
			   width: maxX - minX,
			   height: maxY - minY)
	}
}

public struct CGRectNullableEdges: Sendable, Hashable {
	public var minX: CGFloat?
	public var minY: CGFloat?
	public var maxX: CGFloat?
	public var maxY: CGFloat?
	
	public init(minX: CGFloat?, minY: CGFloat?, maxX: CGFloat?, maxY: CGFloat?) {
		self.minX = minX
		self.minY = minY
		self.maxX = maxX
		self.maxY = maxY
	}
	
	public init(rect: CGRect) {
		minX = rect.minX
		minY = rect.minY
		maxX = rect.maxX
		maxY = rect.maxY
	}
}

public extension CGFloat {
	/// Rounds to the pixel boundary for the scale
	func pixelAligned(scale: CGFloat) -> CGFloat {
		guard scale > 0 else { return self }
		return (self * scale).rounded() / scale
	}
}
