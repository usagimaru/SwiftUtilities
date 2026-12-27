//
//  LayeredView.swift
//
//  Created by usagimaru on 2023/11/13.
//  Copyright © 2023 usagimaru.
//

import Cocoa

public protocol LayerWithContainerView: CALayer {
	/// コンテナビュー
	var view: NSView? { get set }
}

open class LayeredView: NSView {
	
	open override var wantsUpdateLayer: Bool {
		true
	}
	
	public enum Notification: String, NotificationTypeDeclaration {
		case willMoveToWindow
		case didMoveToWindow
		case willRemoveFromWindow
		
		case willMoveToSuperview
		case didMoveToSuperview
		case willRemoveFromSuperview
	}
	
	/// self.layerが未生成の間のフォールバック
	private let _fallbackLayer = CALayer()

	/// ビューのバッキングレイヤー。self.layerが確定前でも常に非Optionalでアクセスできる。
	open var mainLayer: CALayer {
		return layer ?? _fallbackLayer
	}
	public private(set) var backgroundLayer = CALayer()
	
	open var customFlippingFlag: Bool = false
	open override var isFlipped: Bool {
		customFlippingFlag
	}
	
	internal var notificationObs = Notify()
	public private(set) var setupFlag: Bool = false
	
	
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
		if let newSuperview {
			willShow()
			Notify.post(Notification.willMoveToSuperview, sender: self, userInfo: [
				"newSuperview" : newSuperview
			])
		}
		else {
			willRemove()
			Notify.post(Notification.willRemoveFromSuperview, sender: self)
		}
	}

	open override func viewDidMoveToSuperview() {
		Notify.post(Notification.didMoveToSuperview, sender: self)
	}

	open override func viewWillMove(toWindow newWindow: NSWindow?) {
		if let newWindow {
			Notify.post(Notification.willMoveToWindow, sender: self, userInfo: [
				"newWindow" : newWindow
			])
		}
		else {
			Notify.post(Notification.willRemoveFromWindow, sender: self)
		}
	}

	open override func viewDidMoveToWindow() {
		Notify.post(Notification.didMoveToWindow, sender: self)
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
		backgroundLayer.backgroundColor = color.cgColor
		return self
	}
	
	/// CALayerのアニメーションを無効化
	open func preventLayerAnimations(_ animationHandler: () -> Void) {
		CALayer.disableAnimations(animationHandler)
	}
	
	/// CALayerのアニメーションを無効化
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
