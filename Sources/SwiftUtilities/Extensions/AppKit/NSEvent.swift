//
//  NSEvent.swift
//
//  Created by usagimaru on 2023/01/11.
//

import Cocoa

public extension NSEvent {
	
	var plainModifierFlags: NSEvent.ModifierFlags {
		modifierFlags.plain()
	}
	
	var character: Int? {
		// https://stackoverflow.com/questions/24870322/handling-keyboard-events-in-appkit-with-swift
		guard type == .keyDown || type == .keyUp, let first = charactersIgnoringModifiers?.utf16.first
		else { return nil }
		return Int(first)
	}
	
	/// Space key
	var isSpaceKey: Bool {
		keyCode == .space
	}
	
	/// Return key
	var isReturn: Bool {
		specialKey == .carriageReturn
	}
	
	/// Enter key
	var isEnter: Bool {
		specialKey == .enter
	}
	
	/// Return family
	var isReturnFamily: Bool {
		isReturn || isEnter
	}
	
	/// Escape key
	var isEscape: Bool {
		keyCode == .escape
		//charactersIgnoringModifiers == KeyEventChar.escape
	}
	
	/// Tab key
	var isTab: Bool {
		specialKey == .tab
	}
	
	/// Back-tab key (⇧Tab)
	var isBackTab: Bool {
		specialKey == .backTab
	}
	
	/// Tab family
	var isTabFamily: Bool {
		isTab || isBackTab
	}
	
	/// Delete key
	var isDelete: Bool {
		specialKey == .delete
	}
	
	/// Forward delete key
	var isForwardDelete: Bool {
		specialKey == .deleteForward
	}
	
	/// Delete / Backspace key
	var isDeleteOrBackspace: Bool {
		specialKey == .delete || specialKey == .backspace
	}
	
	/// Backspace key
	var isBackspace: Bool {
		specialKey == .backspace
	}
	
	/// Delete family
	var isDeleteFamily: Bool {
		isDelete || isForwardDelete || isBackspace
	}
	
	/// ↑
	var isUpArrow: Bool {
		specialKey == .upArrow
	}
	
	/// ↓
	var isDownArrow: Bool {
		specialKey == .downArrow
	}
	
	/// ←
	var isLeftArrow: Bool {
		specialKey == .leftArrow
	}
	
	/// →
	var isRightArrow: Bool {
		specialKey == .rightArrow
	}
	
	/// Arrow family
	var isArrowFamily: Bool {
		isUpArrow || isDownArrow || isLeftArrow || isRightArrow
		
		/* Old solution
		 
		 switch Int(self.character) {
			case NSUpArrowFunctionKey, NSDownArrowFunctionKey, NSLeftArrowFunctionKey, NSRightArrowFunctionKey:
				return self.modifierFlags.contains(.numericPad)
			case _:
				return false
		 }
		 
		 Note.
		 Arrow keys with modifierFlags:
		 [.numericPad, .function]
		 
		 */
	}
	
	var isNumberKey: Bool {
		characterAsNumber != nil
	}
	
	/// 'Magic Trackpad || Magic Mouse' on scrollWheel()
	var isPreciseMouse: Bool {
		subtype != .mouseEvent
	}
	
	var characterAsNumber: Int? {
		if type == .keyDown || type == .keyUp {
			if let char = charactersIgnoringModifiers {
				return Int(char)
			}
		}
		return nil
	}
	
	func equals(to characterKeyCode: CGKeyCode, plainModifierFlags: NSEvent.ModifierFlags) -> Bool {
		if type == .keyDown || type == .keyUp {
			return (self.plainModifierFlags == plainModifierFlags && keyCode == characterKeyCode)
		}
		else {
			return false
		}
	}
	
	static func mouseEvent(type: NSEvent.EventType,
						   locationInWindow: NSPoint,
						   modifierFlags: NSEvent.ModifierFlags = .init(),
						   timestamp: TimeInterval = ProcessInfo.processInfo.systemUptime,
						   windowNumber: Int,
						   context: NSGraphicsContext? = nil,
						   eventNumber: Int = 0,
						   clickCount: Int = 0,
						   pressure: Float = 0.0) -> NSEvent? {
		NSEvent.mouseEvent(with: type,
						   location: locationInWindow,
						   modifierFlags: modifierFlags,
						   timestamp: timestamp,
						   windowNumber: windowNumber,
						   context: context,
						   eventNumber: eventNumber,
						   clickCount: clickCount,
						   pressure: pressure)
	}
	
	static func keyEvent(type: NSEvent.EventType,
						 locationInWindow: NSPoint = .zero,
						 modifierFlags: NSEvent.ModifierFlags = .init(),
						 timestamp: TimeInterval = ProcessInfo.processInfo.systemUptime,
						 windowNumber: Int,
						 context: NSGraphicsContext? = nil,
						 characters: String = "",
						 charactersIgnoringModifiers: String = "",
						 isARepeat: Bool = false,
						 keyCode: UInt16) -> NSEvent? {
		NSEvent.keyEvent(with: type,
						 location: locationInWindow,
						 modifierFlags: modifierFlags,
						 timestamp: timestamp,
						 windowNumber: windowNumber,
						 context: context,
						 characters: characters,
						 charactersIgnoringModifiers: charactersIgnoringModifiers,
						 isARepeat: isARepeat,
						 keyCode: keyCode)
	}
	
}

public extension NSEvent.ModifierFlags {
	
	func deviceIndependence() -> NSEvent.ModifierFlags {
		// https://stackoverflow.com/questions/6084266/check-modifierflags-of-nsevent-if-a-certain-modifier-was-pressed-but-no-other
		// https://stackoverflow.com/questions/47255354/swift-4-bitwise-and-for-nsevent-modifierflags
		// https://github.com/sindresorhus/Plash/blob/main/Plash/Utilities.swift
		intersection(.deviceIndependentFlagsMask)
	}
	
	/// 付随するデバイス固有フラグを除外。
	/// デバイス固有フラグとは、デバイス固有の情報——例えば左Shiftか右Shiftか、どのキーボードデバイスかなど——を含みます。
	/// 純粋に修飾キーの意味だけを取るならデバイス固有フラグを除外します。
	func plain() -> NSEvent.ModifierFlags {
		self.subtracting([.capsLock])
			.deviceIndependence()
			.reduceNavigationKeySpecificFlags()
	}
	
	/// ナビゲーション系キー (Arrow, Home, End, PageUp, PageDown, Help, Forward Delete) に付随するフラグを除外
	func reduceNavigationKeySpecificFlags() -> NSEvent.ModifierFlags {
		self.subtracting([.numericPad, .function])
	}
	
	/// 数字パッドキーに付随するフラグを除外
	func reduceNumberPadFlag() -> NSEvent.ModifierFlags {
		self.subtracting([.numericPad])
	}
	
	func containsCommand(exclusive: Bool = true) -> Bool {
		if exclusive {
			return plain() == .command
		}
		else {
			return contains(.command)
		}
	}
	
	func containsShift(exclusive: Bool = true) -> Bool {
		if exclusive {
			return plain() == .shift
		}
		else {
			return contains(.shift)
		}
	}
	
	func containsOption(exclusive: Bool = true) -> Bool {
		if exclusive {
			return plain() == .option
		}
		else {
			return contains(.option)
		}
	}
	
	func containsControl(exclusive: Bool = true) -> Bool {
		if exclusive {
			return plain() == .control
		}
		else {
			return contains(.control)
		}
	}
	
	func containsShiftOrCommand(exclusive: Bool = true) -> Bool {
		if exclusive {
			return plain() == .shift || plain() == .command
		}
		else {
			return contains(.shift) || contains(.command)
		}
	}
	
}

