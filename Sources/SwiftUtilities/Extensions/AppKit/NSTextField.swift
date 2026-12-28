//
//  NSTextField.swift
//
//  Created by usagimaru on 2021/06/01.
//  Copyright © 2021 usagimaru
//

import Cocoa

public extension NSTextField {
	
	@IBInspectable var stringValueLocalizable: String {
		get {
			self.stringValue
		}
		set {
			stringValue = NSLocalizedString(newValue, comment: newValue)
		}
	}

	@IBInspectable var placeholderStringLocalizable: String {
		get {
			self.placeholderString ?? ""
		}
		set {
			placeholderString = NSLocalizedString(newValue, comment: newValue)
		}
	}

	/// Sets the full text as the tooltip only when the text is truncated
	/// - Parameter availableWidth: Actual visible width when other elements overlap and narrow the display area
	func updateToolTipForTruncation(availableWidth: CGFloat? = nil) {
		guard currentEditor() == nil else {
			toolTip = nil
			return
		}

		let titleWidth = (cell as? NSTextFieldCell)?.titleRect(forBounds: bounds).width ?? bounds.width
		let width = min(titleWidth, availableWidth ?? titleWidth)
		toolTip = attributedStringValue.size().width > width ? stringValue : nil
	}

	func setObliquedString(_ string: String, isLightColor: Bool) {
		let font = font ?? NSFont.systemFont(ofSize: NSFont.systemFontSize)
		let attributes: [NSAttributedString.Key: Any] = [
			.font: font,
			.obliqueness: 0.2,
			.foregroundColor: isLightColor ? NSColor.labelColor : NSColor.tertiaryLabelColor,
		]

		attributedStringValue = NSAttributedString(string: string, attributes: attributes)
	}

	func setObliquedPlaceholderString(_ string: String) {
		let font = font ?? NSFont.systemFont(ofSize: NSFont.systemFontSize)
		let attributes: [NSAttributedString.Key: Any] = [
			.font: font,
			.obliqueness: 0.2,
			.foregroundColor: NSColor.placeholderTextColor,
		]

		placeholderAttributedString = NSAttributedString(string: string, attributes: attributes)
	}
	
	/// Transforms and applies the current font. If no font is set, uses the system font for the control size
	func updateFont(_ transform: (NSFont) -> NSFont?) {
		let base = font ?? NSFont.system(controlSize: controlSize).standard()
		if let newFont = transform(base) {
			font = newFont
		}
	}

	/// Placeholder font
	var placeholderFont: NSFont? {
		get {
			guard let attributed = placeholderAttributedString, attributed.length > 0 else { return nil }
			return attributed.attribute(.font, at: 0, effectiveRange: nil) as? NSFont
		}
		set {
			let string = placeholderAttributedString?.string ?? placeholderString ?? ""
			guard let newValue else {
				placeholderAttributedString = nil
				placeholderString = string
				return
			}
			placeholderAttributedString = NSAttributedString(string: string, attributes: [
				.font: newValue,
				.foregroundColor: NSColor.placeholderTextColor,
			])
		}
	}

}

public extension NSTextField {
	
	static func label(with string: String?,
					  textColor: NSColor = .labelColor,
					  font: NSFont? = nil,
					  controlSize: NSControl.ControlSize = .regular,
					  alignment: NSTextAlignment = .natural,
					  isSelectable: Bool = false) -> NSTextField
	{
		let label = NSTextField()
		label.stringValue = string ?? ""
		label.textColor = textColor
		label.font = font ?? .systemFont(ofSize: NSFont.systemFontSize)
		label.controlSize = controlSize
		label.alignment = alignment
		label.isBordered = false
		label.isEditable = false
		label.isSelectable = isSelectable
		label.backgroundColor = .clear
		
		return label
	}

}

public extension Notification {

	/// Kind of the movement that ended editing, contained in the end-editing notification
	@MainActor
	var textMovement: NSTextMovement? {
		(userInfo?[NSText.movementUserInfoKey] as? Int).flatMap(NSTextMovement.init(rawValue:))
	}

}

