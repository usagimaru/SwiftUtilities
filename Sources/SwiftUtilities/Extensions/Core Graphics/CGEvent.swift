//
//  CGEvent.swift
//
//  Created by usagimaru on 2023/03/05.
//

import Foundation
import CoreGraphics

public extension CGEvent {
	
	// https://developer.apple.com/documentation/coregraphics/cgeventfield
	// https://www.hammerspoon.org/docs/hs.eventtap.event.html
	
	var sourcePID: Int64 {
		getIntegerValueField(.eventSourceUnixProcessID)
	}
	
	var targetPID: Int64 {
		getIntegerValueField(.eventTargetUnixProcessID)
	}
	
	var keyCode: CGKeyCode {
		CGKeyCode(getIntegerValueField(.keyboardEventKeycode))
	}
	
	/// Returns the Unicode string for the key event
	var keyCharacter: String? {
		var buffer = [UniChar](repeating: 0, count: 4)
		var length = 0
		
		// Multiple characters may be returned when dead key composition fails (e.g. `^` + `z` → `^z` on a French keyboard), so the buffer holds 4 characters.
		keyboardGetUnicodeString(maxStringLength: 4,
								 actualStringLength: &length,
								 unicodeString: &buffer)
		guard length > 0 else { return nil }
		return String(utf16CodeUnits: buffer, count: length)
	}
	
	var isAutorepeatKeyEvent: Bool {
		getIntegerValueField(.keyboardEventAutorepeat) != 0
	}
	
	var scrollWheelDeltaY: Int64 {
		getIntegerValueField(.scrollWheelEventDeltaAxis1)
	}
	
	var scrollWheelDeltaX: Int64 {
		getIntegerValueField(.scrollWheelEventDeltaAxis2)
	}
	
	var mouseButtonNumber: Int64 {
		getIntegerValueField(.mouseEventButtonNumber)
	}
	
	var mouseEventNumber: Int64 {
		getIntegerValueField(.mouseEventNumber)
	}
	
	var isSingleClick: Bool {
		getIntegerValueField(.mouseEventClickState) == 1
	}
	
	var isDoubleClick: Bool {
		getIntegerValueField(.mouseEventClickState) == 2
	}
	
	var isTripleClick: Bool {
		getIntegerValueField(.mouseEventClickState) == 3
	}
	
	var windowUnderMouse: CGWindowID {
		CGWindowID(getIntegerValueField(.mouseEventWindowUnderMousePointer))
	}
	
	var windowUnderMouseThatCanHandle: CGWindowID {
		CGWindowID(getIntegerValueField(.mouseEventWindowUnderMousePointerThatCanHandleThisEvent))
	}
	
}
