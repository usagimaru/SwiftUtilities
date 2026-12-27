//
//  String.swift
//
//  Copyright © 2018 usagimaru. All rights reserved.
//

import Cocoa

public extension String {
	func size(with font: NSFont) -> CGSize {
		(self as NSString).size(withAttributes: [.font: font])
	}
	
	/// substringing in NSString and NSRange
	func substring(with range: NSRange) -> String {
		(self as NSString).substring(with: range)
	}
	
	/// 連番名を作る
	/// - Parameters:
	///   - baseName: 元になる文字列
	///   - existingNames: 既存名の一覧
	///   - strippingSuffix: trueの場合、baseNameが既に番号付き（例: "Doc 2"）ならsuffixを剥がして元の系列から探す
	/// - Returns: 連番の接尾辞を付与した名前
	static func sequencedName(with baseName: String,
							  existingNames: [String],
							  strippingSuffix: Bool = false) -> String
	{
		let resolvedBase: String
		if strippingSuffix {
			// 末尾の「 数字」を剥がす（例: "Doc 2" → "Doc"）
			if let range = baseName.range(of: #" \d+$"#, options: .regularExpression) {
				resolvedBase = String(baseName[..<range.lowerBound])
			}
			else {
				resolvedBase = baseName
			}
		}
		else {
			resolvedBase = baseName
		}

		if !existingNames.contains(resolvedBase) { return resolvedBase }

		var count = 2
		while existingNames.contains("\(resolvedBase) \(count)") {
			count += 1
		}
		return "\(resolvedBase) \(count)"
	}
	
}
