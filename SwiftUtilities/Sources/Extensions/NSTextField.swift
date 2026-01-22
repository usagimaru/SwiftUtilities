//
//  NSTextField.swift
//
//  Created by usagimaru on 2021/06/01.
//  Copyright © 2021 usagimaru
//

import Cocoa

extension NSTextField {
	
	@IBInspectable var stringValueLocalizable: String {
		get {
			self.stringValueLocalizable
		}
		set {
			stringValue = NSLocalizedString(newValue, comment: newValue)
		}
	}

	@IBInspectable var placeholderStringLocalizable: String {
		get {
			self.placeholderStringLocalizable
		}
		set {
			placeholderString = NSLocalizedString(newValue, comment: newValue)
		}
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
	
	/// 等幅数字を適用
	func applySFMonospacedDigitFont(_ size: CGFloat = NSFont.systemFontSize, weight: NSFont.Weight = .regular) {
		self.font = NSFont.monospacedDigitSystemFont(ofSize: size, weight: weight)
	}
	
	/// 等幅数字を適用
	func applySFMonospacedDigitFontBasedOnCurrent() {
		if let pointSize = self.font?.pointSize, let weight = self.font?.weight {
			self.font = NSFont.monospacedDigitSystemFont(ofSize: pointSize, weight: weight)
		}
	}
	
	/// プレースホルダに等幅数字を適用
	func applySFMonospacedDigitFontForPlaceholder(_ size: CGFloat = NSFont.systemFontSize, weight: NSFont.Weight = .regular) {
		let str = NSAttributedString(string: self.placeholderString ?? "",
									 attributes: [
										NSAttributedString.Key.font : NSFont.monospacedDigitSystemFont(ofSize: size, weight: weight)
									 ])
		self.placeholderAttributedString = str
	}
	
	/// Menloを適用
	func applyMenloFont() {
		let font = NSFont(name: "Menlo-Regular", size: NSFont.systemFontSize) ?? NSFont.monospacedDigitSystemFont(ofSize: NSFont.systemFontSize, weight: .regular)
		self.font = font
	}
	
	/// プレースホルダにMenloを適用
	func applyMenloFontForPlaceholder(_ size: CGFloat = NSFont.systemFontSize, weight: NSFont.Weight = .regular) {
		let font = NSFont(name: "Menlo-Regular", size: NSFont.systemFontSize) ?? NSFont.monospacedDigitSystemFont(ofSize: size, weight: weight)
		let str = NSAttributedString(string: self.placeholderString ?? "",
									 attributes: [
										NSAttributedString.Key.foregroundColor : NSColor.placeholderTextColor,
										NSAttributedString.Key.font : font
									 ])
		self.placeholderAttributedString = str
	}
	
}

extension NSTextField {
	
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

