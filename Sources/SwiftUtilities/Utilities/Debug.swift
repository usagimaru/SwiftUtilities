//
//  Debug.swift
//
//  Created by usagimaru on 2024/04/25.
//  Copyright © 2024 usagimaru.
//

import Foundation

#if DEBUG_UTILITIES
public extension NSObject {
	
	@discardableResult
	class func swizzle(targetClassName: String, originalSelectorName: String, replacedSelectorName: String, overriddenClass: AnyClass) -> Bool {
		if let targetClass = NSClassFromString(targetClassName) {
			let targetSelector = NSSelectorFromString(originalSelectorName)
			let selectorReplaced = NSSelectorFromString(replacedSelectorName)
			
			if let method = class_getInstanceMethod(targetClass, targetSelector),
			   let method_override = class_getInstanceMethod(overriddenClass, targetSelector) {
				class_addMethod(targetClass,
								selectorReplaced,
								method_getImplementation(method),
								method_getTypeEncoding(method))
				method_exchangeImplementations(method, method_override)
				return true
			}
		}
		return false
	}
	
	private static func _printMethodNamesForClass(cls: AnyClass) {
		var methodCount: UInt32 = 0
		let methodList = class_copyMethodList(cls, &methodCount)
		if let methodList = methodList, methodCount > 0 {
			enumerateCArray(array: methodList, count: methodCount) { i, m in
				let name = methodName(method: m) ?? "unknown"
				print("#\(i): \(name)")
			}
			
			free(methodList)
		}
	}
	
	static func printMethodNamesForClass() {
		_printMethodNamesForClass(cls: self)
	}
	
	static func enumerateCArray<T>(array: UnsafePointer<T>, count: UInt32, f: (UInt32, T) -> Void) {
		var ptr = array
		for i in 0..<count {
			f(i, ptr.pointee)
			ptr = ptr.advanced(by: 1)
		}
	}
	
	static func methodName(method: Method) -> String? {
		let sel = method_getName(method)
		let methodName = String(cString: sel_getName(sel))

		// https://gist.github.com/usagimaru/69887a118a6a277113dcaca034b393c3
		// https://developer.apple.com/library/archive/documentation/Cocoa/Conceptual/ObjCRuntimeGuide/Articles/ocrtTypeEncodings.html#//apple_ref/doc/uid/TP40008048-CH100
		let returnTypePtr = method_copyReturnType(method)
		let returnType = String(cString: returnTypePtr)
		free(returnTypePtr)

		let typeName: String = {
			if let encoding = method_getTypeEncoding(method) {
				return String(cString: encoding)
			}
			return ""
		}()

		return "[\(returnType)] \(methodName) \(typeName)"
	}
	
	static func printMethodNamesForClassNamed(classname: String) {
		// NSClassFromString() is declared to return AnyClass!, but should be AnyClass?
		let maybeClass: AnyClass? = NSClassFromString(classname)
		if let cls: AnyClass = maybeClass {
			_printMethodNamesForClass(cls: cls)
		} else {
			print("\(classname): no such class")
		}
	}
}
#endif
