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
		sqrt(pow(location.x - x, 2) + pow(location.y - y, 2))
	}
	
	func radian(to location: CGPoint) -> CGFloat {
		atan2(location.y - y, location.x - x)
	}
	
	/// Y座標系を反転（例: Cocoa座標 ↔ 上方向原点座標）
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
	mutating func abs() -> CGSize {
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
	
	func absValue() -> CGSize {
		var s = self
		return s.abs()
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
	mutating func insetBy(_ dx: CGFloat, _ dy: CGFloat) -> CGSize {
		add(width: dx, height: dy)
	}
	
	@discardableResult
	mutating func half() -> CGSize {
		multiply(0.5)
	}
	
	func smallerSide() -> CGFloat {
		min(width, height)
	}
	
	func largerSide() -> CGFloat {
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
		origin.round()
		size.round()
		return self
	}
	
	@discardableResult
	mutating func ceil() -> CGRect {
		origin.ceil()
		size.ceil()
		return self
	}

	@discardableResult
	mutating func floor() -> CGRect {
		origin.floor()
		size.floor()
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
	
	func center() -> CGPoint {
		CGPoint(x: midX, y: midY)
	}
	
	func edges() -> CGRectEdges {
		CGRectEdges(rect: self)
	}
	
	func insetBy(_ d: CGFloat) -> Self {
		insetBy(dx: d, dy: d)
	}
	
	func offsetBy(_ d: CGFloat) -> Self {
		offsetBy(dx: d, dy: d)
	}
	
	/// Y座標系を反転（例: Cocoa座標 ↔ 上方向原点座標）
	func flippedVertically(containerHeight: CGFloat) -> Self {
		CGRect(x: origin.x,
			   y: containerHeight - origin.y - height,
			   width: width,
			   height: height)
	}
}

public struct CGRectEdges {
	public var top: CGFloat
	public var left: CGFloat
	public var bottom: CGFloat
	public var right: CGFloat
	
	public init(top: CGFloat, left: CGFloat, bottom: CGFloat, right: CGFloat) {
		self.top = top
		self.left = left
		self.bottom = bottom
		self.right = right
	}
	
	public init(rect: CGRect) {
		top = rect.minY
		left = rect.minX
		bottom = rect.maxY
		right = rect.maxX
	}
	
	public func rect() -> CGRect {
		CGRect(x: left,
			   y: top,
			   width: right - left,
			   height: bottom - top)
	}
}

public struct CGRectNullableEdges {
	public var top: CGFloat?
	public var left: CGFloat?
	public var bottom: CGFloat?
	public var right: CGFloat?
	
	public init(top: CGFloat?, left: CGFloat?, bottom: CGFloat?, right: CGFloat?) {
		self.top = top
		self.left = left
		self.bottom = bottom
		self.right = right
	}
	
	public init(rect: CGRect) {
		top = rect.minY
		left = rect.minX
		bottom = rect.maxY
		right = rect.maxX
	}
}
