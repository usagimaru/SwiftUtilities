//
//  CGPath+Superellipse.swift
//
//  Created by usagimaru on 2026/12/28.
//

import CoreGraphics
import SwiftUI

public extension CGPath {

	/// Makes a rounded rectangle path with continuous (smooth) corners
	static func continuousRoundedRect(in rect: CGRect, cornerRadius: CGFloat) -> CGPath {
		RoundedRectangle(cornerRadius: cornerRadius, style: .continuous).path(in: rect).cgPath
	}

	/// Makes a rounded rectangle path with continuous (smooth) corners
	static func continuousRoundedRect(in rect: CGRect, cornerSize: CGSize) -> CGPath {
		RoundedRectangle(cornerSize: cornerSize, style: .continuous).path(in: rect).cgPath
	}

}
