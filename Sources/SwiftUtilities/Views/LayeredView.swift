//
//  LayeredView.swift
//
//  Created by usagimaru on 2023/11/13.
//  Copyright © 2023 usagimaru.
//

import Cocoa

public protocol LayerWithContainerView: CALayer {
	/// Container view. The view holds this layer, so implement this as a weak reference.
	var view: NSView? { get set }
}

open class LayeredView: NSView {
	
	open override var wantsUpdateLayer: Bool {
		true
	}
	
	public enum Notification: String, NotificationTypeDeclaration {
		// Include the module name to avoid name collisions with other modules
		public static func prefix() -> String {
			String(reflecting: Self.self)
		}

		case willMoveToWindow
		case didMoveToWindow
		case willRemoveFromWindow
		
		case willMoveToSuperview
		case didMoveToSuperview
		case willRemoveFromSuperview
	}
	
	/// Fallback while self.layer is not yet created
	private let _fallbackLayer = CALayer()

	/// Backing layer of the view. Always accessible as non-optional, even before self.layer is set.
	open var mainLayer: CALayer {
		return layer ?? _fallbackLayer
	}
	public private(set) var backgroundLayer = CALayer()

	/// Background color that follows appearance changes.
	/// A color set directly on the background layer may be overwritten with this value when the appearance changes.
	open var backgroundColor: NSColor? {
		didSet {
			applyBackgroundColor()
		}
	}
	
	open var customFlippingFlag: Bool = false
	open override var isFlipped: Bool {
		customFlippingFlag
	}
	
	public private(set) var setupFlag: Bool = false

	/// Whether to post notifications when the view moves to a superview or window. Disabled by default, so set true to receive the notifications.
	open var postsHierarchyNotifications: Bool = false
	
	
	// MARK: -
	
	public override init(frame frameRect: NSRect) {
		super.init(frame: frameRect)
		setup()
	}
	
	public required init?(coder: NSCoder) {
		super.init(coder: coder)
		setup()
	}
	
	open override func viewWillMove(toSuperview newSuperview: NSView?) {
		super.viewWillMove(toSuperview: newSuperview)
		if let newSuperview {
			willShow()
			post(Notification.willMoveToSuperview, userInfo: [
				"newSuperview" : newSuperview
			])
		}
		else {
			willRemove()
			post(Notification.willRemoveFromSuperview)
		}
	}

	open override func viewDidMoveToSuperview() {
		super.viewDidMoveToSuperview()
		post(Notification.didMoveToSuperview)
	}

	open override func viewWillMove(toWindow newWindow: NSWindow?) {
		super.viewWillMove(toWindow: newWindow)
		if let newWindow {
			post(Notification.willMoveToWindow, userInfo: [
				"newWindow" : newWindow
			])
		}
		else {
			post(Notification.willRemoveFromWindow)
		}
	}

	open override func viewDidMoveToWindow() {
		super.viewDidMoveToWindow()
		post(Notification.didMoveToWindow)
	}

	private func post(_ notification: Notification, userInfo: [AnyHashable : Any]? = nil) {
		guard postsHierarchyNotifications else { return }
		Notify.post(notification, sender: self, userInfo: userInfo)
	}
	
	open func willShow() {}
	open func willRemove() {}
	
	open func setup() {
		if !setupFlag {
			wantsLayer = true
			layerContentsRedrawPolicy = .onSetNeedsDisplay
			layer?.disableSpecificImplicitAnimations()
			setupFlag = true
		}
	}
	
	open override func viewDidChangeEffectiveAppearance() {
		super.viewDidChangeEffectiveAppearance()
		applyBackgroundColor()
		NSAppearance.perform {
			needsDisplay = true
		}
	}
	
	open override func viewDidChangeBackingProperties() {
		super.viewDidChangeBackingProperties()
		backgroundLayer.contentsScale = window?.backingScaleFactor ?? 1.0
	}
	
	open override func layout() {
		super.layout()
		preventLayerAnimations {
			if layer != nil && backgroundLayer.superlayer == nil {
				mainLayer.insertSublayer(backgroundLayer, at: 0)
			}
			backgroundLayer.frame = bounds
		}
	}
	
	open override func updateLayer() {
	}
	
	
	// MARK: -
	
	@discardableResult
	open func backgroundColor(_ color: NSColor) -> Self {
		backgroundColor = color
		return self
	}

	private func applyBackgroundColor() {
		// CGColor is fixed at conversion, so convert it with the view's appearance each time the appearance changes
		effectiveAppearance.performAsCurrentDrawingAppearance {
			backgroundLayer.backgroundColor = backgroundColor?.cgColor
		}
	}
	
	/// Disables CALayer animations
	open func preventLayerAnimations(_ animationHandler: () -> Void) {
		CALayer.disableAnimations(animationHandler)
	}
	
	/// Disables CALayer animations
	open func preventLayerAnimations(_ animationHandler: () -> Void, completionHandler: @escaping (() -> Void)) {
		CALayer.disableAnimations(animationHandler, completionHandler: completionHandler)
	}
	
	
	// MARK: -
	
	open func addSublayer<T: LayerWithContainerView>(_ layer: T) {
		mainLayer.addSublayer(layer)
		layer.view = self
	}
	
	open func insertSublayer<T: LayerWithContainerView>(_ layer: T, atIndex: UInt32) {
		mainLayer.insertSublayer(layer, at: atIndex)
		layer.view = self
	}
	
	open func insertSublayer<T: LayerWithContainerView>(_ layer: T, above: CALayer?) {
		mainLayer.insertSublayer(layer, above: above)
		layer.view = self
	}
	
	open func insertSublayer<T: LayerWithContainerView>(_ layer: T, below: CALayer?) {
		mainLayer.insertSublayer(layer, below: below)
		layer.view = self
	}
	
	open func replaceSublayer<T: LayerWithContainerView>(oldLayer: CALayer, with layer: T) {
		mainLayer.replaceSublayer(oldLayer, with: layer)
		layer.view = self
	}
	
}
