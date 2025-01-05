//
//  NSGestureRecognizer.swift
//
//  Created by usagimaru on 2024/06/05.
//  Copyright © 2024 usagimaru.
//

import Cocoa

typealias GestureRecognizerCallbackBlock = (NSGestureRecognizer) -> ()

extension NSGestureRecognizer {
	
	private static let _associatedObjectCallbackKey = malloc(1)!
	private var callback: GestureRecognizerCallbackBlock? {
		set {
			if let newValue {
				withUnsafePointer(to: Self._associatedObjectCallbackKey) {
					objc_setAssociatedObject(self, $0, newValue, objc_AssociationPolicy.OBJC_ASSOCIATION_RETAIN)
				}
			}
		}
		get {
			objc_getAssociatedObject(self, Self._associatedObjectCallbackKey) as? GestureRecognizerCallbackBlock
		}
	}
	
	/// NSGestureRecognizer initializer with delegate setter
	convenience init(target: Any?, action: Selector?, delegate: NSGestureRecognizerDelegate?) {
		self.init(target: target, action: action)
		self.delegate = delegate
	}
	
	/// Block-based NSGestureRecognizer initializer
	convenience init(_ callback: @escaping GestureRecognizerCallbackBlock, delegate: NSGestureRecognizerDelegate? = nil) {
		self.init()
		self.target = self
		self.action = #selector(_gestureAction(_:))
		self.callback = callback
		self.delegate = delegate
	}
	
	@objc private func _gestureAction(_ sender: Any) {
		self.callback?(self)
	}
	
}
