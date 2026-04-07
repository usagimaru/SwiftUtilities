//
//  LayeredView.swift
//
//  Created by usagimaru on 2023/11/13.
//  Copyright © 2023 usagimaru.
//

import Cocoa

protocol LayerWithContainerView: CALayer {
	/// コンテナビュー
	var view: NSView? { get set }
}

class LayeredView: NSView {
	
	override var wantsUpdateLayer: Bool {
		true
	}
	
	enum Notification: String, NotificationTypeDeclaration {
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
	var mainLayer: CALayer {
		return layer ?? _fallbackLayer
	}
	private(set) var backgroundLayer = CALayer()
	
	var customFlippingFlag: Bool = false
	override var isFlipped: Bool {
		customFlippingFlag
	}
	
	internal var notificationObs = Notify()
	private(set) var setupFlag: Bool = false
	
	
	// MARK: -
	
	override init(frame frameRect: NSRect) {
		super.init(frame: frameRect)
		setup()
	}
	
	required init?(coder: NSCoder) {
		super.init(coder: coder)
		setup()
	}
	
	override func viewWillMove(toSuperview newSuperview: NSView?) {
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

	override func viewDidMoveToSuperview() {
		Notify.post(Notification.didMoveToSuperview, sender: self)
	}

	override func viewWillMove(toWindow newWindow: NSWindow?) {
		if let newWindow {
			Notify.post(Notification.willMoveToWindow, sender: self, userInfo: [
				"newWindow" : newWindow
			])
		}
		else {
			Notify.post(Notification.willRemoveFromWindow, sender: self)
		}
	}

	override func viewDidMoveToWindow() {
		Notify.post(Notification.didMoveToWindow, sender: self)
	}
	
	func willShow() {}
	func willRemove() {}
	
	func setup() {
		if !setupFlag {
			wantsLayer = true
			layerContentsRedrawPolicy = .onSetNeedsDisplay
			layer?.disableSpecificImplicitAnimations()
			setupFlag = true
		}
	}
	
	override func viewDidChangeEffectiveAppearance() {
		super.viewDidChangeEffectiveAppearance()
		NSAppearance.perform {
			needsDisplay = true
		}
	}
	
	override func viewDidChangeBackingProperties() {
		super.viewDidChangeBackingProperties()
		backgroundLayer.contentsScale = window?.backingScaleFactor ?? 1.0
	}
	
	override func layout() {
		super.layout()
		preventLayerAnimations {
			if layer != nil && backgroundLayer.superlayer == nil {
				mainLayer.insertSublayer(backgroundLayer, at: 0)
			}
			backgroundLayer.frame = bounds
		}
	}
	
	override func updateLayer() {
	}
	
	
	// MARK: -
	
	@discardableResult
	func backgroundColor(_ color: NSColor) -> Self {
		backgroundLayer.backgroundColor = color.cgColor
		return self
	}
	
	/// CALayerのアニメーションを無効化
	func preventLayerAnimations(_ animationHandler: () -> Void) {
		CALayer.disableAnimations(animationHandler)
	}
	
	/// CALayerのアニメーションを無効化
	func preventLayerAnimations(_ animationHandler: () -> Void, completionHandler: @escaping (() -> Void)) {
		CALayer.disableAnimations(animationHandler, completionHandler: completionHandler)
	}
	
	
	// MARK: -
	
	func addSublayer<T: LayerWithContainerView>(_ layer: T) {
		mainLayer.addSublayer(layer)
		layer.view = self
	}
	
	func insertSublayer<T: LayerWithContainerView>(_ layer: T, atIndex: UInt32) {
		mainLayer.insertSublayer(layer, at: atIndex)
		layer.view = self
	}
	
	func insertSublayer<T: LayerWithContainerView>(_ layer: T, above: CALayer?) {
		mainLayer.insertSublayer(layer, above: above)
		layer.view = self
	}
	
	func insertSublayer<T: LayerWithContainerView>(_ layer: T, below: CALayer?) {
		mainLayer.insertSublayer(layer, below: below)
		layer.view = self
	}
	
	func replaceSublayer<T: LayerWithContainerView>(oldLayer: CALayer, with layer: T) {
		mainLayer.replaceSublayer(oldLayer, with: layer)
		layer.view = self
	}
	
}
