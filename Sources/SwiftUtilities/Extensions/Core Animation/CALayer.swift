//
//  CALayer.swift
//
//  Copyright © 2018 usagimaru.
//

import QuartzCore

public extension CALayer {
	
	var origin: CGPoint {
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
	
	var size: CGSize {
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
	
	// MARK: -
	
	func setBorderColor(_ color: CGColor?, width: CGFloat = 1.0) {
		borderColor = color
		borderWidth = width
	}
	
	func setDebugBorder(_ color: CGColor?, width: CGFloat = 1.0) -> Self {
#if DEBUG
		borderColor = color
		borderWidth = width
#endif
		return self
	}
	
	func setCornerRadius(_ radius: CGFloat, curve: CALayerCornerCurve = .continuous) {
		cornerRadius = radius
		cornerCurve = curve
	}
	
	@MainActor
	func setShadow(offsetX: CGFloat = 0,
				   offsetY: CGFloat,
				   radius: CGFloat,
				   opacity: Float,
				   color: CGColor? = nil,
				   path: CGPath? = nil,
				   synchronize: Bool = true) {
		if synchronize {
			shadowOffset = CGSize(width: offsetX, height: offsetY)
			shadowRadius = radius
			shadowOpacity = opacity
			shadowColor = color
			shadowPath = path
		}
		else {
			// Shadows may not be applied correctly when the appearance changes, so delay the execution
			DispatchQueue.main.async { [weak self] in
				self?.shadowOffset = CGSize(width: offsetX, height: offsetY)
				self?.shadowRadius = radius
				self?.shadowOpacity = opacity
				self?.shadowColor = color
				self?.shadowPath = path
			}
		}
	}
	
	func removeShadow() {
		shadowOffset = .zero
		shadowRadius = 0
		shadowOpacity = 0
		shadowColor = nil
		shadowPath = nil
	}
	
	/// Animation block for CALayer.
	/// By default, respects the Reduce Motion setting and disables animations when it is enabled.
	/// To animate even when Reduce Motion is enabled, specify `respectsReduceMotion: false`.
	class func animate(enabled: Bool, duration: TimeInterval? = nil, respectsReduceMotion: Bool = true, animations: () -> Void, completionHandler: (() -> Void)? = nil) {
		let enabled = enabled && !(respectsReduceMotion && Accessibility.isMotionReduced)

		CATransaction.begin()
		CATransaction.setDisableActions(!enabled)
		CATransaction.setCompletionBlock(completionHandler)
		
		if enabled {
			CATransaction.setAnimationDuration(duration ?? CATransaction.animationDuration())
		} else {
			CATransaction.setAnimationDuration(0)
		}
		
		animations()
		
		CATransaction.commit()
	}
	
	/// Block with animations disabled
	class func disableAnimations(_ animationHandler: () -> Void, completionHandler: (() -> Void)? = nil) {
		animate(enabled: false, animations: animationHandler, completionHandler: completionHandler)
	}
	
	/// Block with animations disabled
	func disableAnimations(_ animationHandler: () -> Void) {
		Self.animate(enabled: false, animations: animationHandler, completionHandler: nil)
	}
	
	/// Disables some implicit animations
	func disableSpecificImplicitAnimations() {
		let actions = [
			"anchorPoint": NSNull(),
			"anchorPointZ": NSNull(),
			"masksToBounds": NSNull(),
			"bounds": NSNull(),
			"sublayers": NSNull(),
			"position": NSNull(),
			"transform": NSNull(),
			kCAOnOrderIn: NSNull(),
			kCAOnOrderOut: NSNull(),
			"contentsScale": NSNull(),
			"rasterizationScale": NSNull(),
			// "transition" : NSNull(),
		]
		
		self.actions = actions
	}
	
	/// Disables implicit animations
	func disableImplicitAnimations() {
		let actions = [
			"anchorPoint": NSNull(),
			"anchorPointZ": NSNull(),
			"masksToBounds": NSNull(),
			"bounds": NSNull(),
			"sublayers": NSNull(),
			"position": NSNull(),
			"transform": NSNull(),
			"contents": NSNull(),
			"contentsScale": NSNull(),
			"rasterizationScale": NSNull(),
			"contentsCenter": NSNull(),
			"cornerRadius": NSNull(),
			"borderWidth": NSNull(),
			"borderColor": NSNull(),
			"opacity": NSNull(),
			"shadowColor": NSNull(),
			"shadowOpacity": NSNull(),
			"shadowOffset": NSNull(),
			"shadowRadius": NSNull(),
			"shadowPath": NSNull(),
			kCAOnOrderIn: NSNull(),
			kCAOnOrderOut: NSNull(),
		]
		
		self.actions = actions
	}
	
}

public extension CALayer {
	
	@discardableResult
	func frame(x: CGFloat? = nil, y: CGFloat? = nil, width: CGFloat? = nil, height: CGFloat? = nil) -> Self {
		var newFrame = frame
		if let x {
			newFrame.origin.x = x
		}
		if let y {
			newFrame.origin.y = y
		}
		if let width {
			newFrame.size.width = width
		}
		if let height {
			newFrame.size.height = height
		}
		frame = newFrame
		
		return self
	}
	
	@discardableResult
	func frame(_ rect: CGRect) -> Self {
		self.frame = rect
		return self
	}
	
	@discardableResult
	func frame(origin: CGPoint? = nil, size: CGSize? = nil) -> Self {
		var newFrame = frame
		if let origin {
			newFrame.origin = origin
		}
		if let size {
			newFrame.size = size
		}
		frame = newFrame
		return self
	}
	
	func bringToFrontmost() {
		superlayer?.addSublayer(self)
	}

	func sendToBackmost() {
		superlayer?.insertSublayer(self, at: 0)
	}
	
}
