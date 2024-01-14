//
//  String.swift
//
//  Copyright © 2018 usagimaru. All rights reserved.
//

import Cocoa

extension String {
	func localized() -> String {
		NSLocalizedString(self, comment: self)
	}
	
	func localizedMenuTitle() -> String {
		NSLocalizedString(self, tableName: "MainMenu", comment: self)
	}
	
	func size(ofFont font: NSFont) -> CGSize {
		(self as NSString).size(withAttributes: [.font: font])
	}
}

extension String {
	
	/// substringing in NSString and NSRange
	func substring(with range: NSRange) -> String {
		(self as NSString).substring(with: range)
	}
	
	/// 連番名を作る
	/// - Parameters:
	///   - baseName: 元になる文字列
	///   - existingNames: baseName に接尾辞（連番）を付与した既存名の一覧
	/// - Returns: 連番の接尾辞を付与した名前
	static func sequencedName(with baseName: String, existingNames: [String]) -> String {
		func shouldRename(_ baseName: String, count: Int = 2) -> String {
			if existingNames.contains(baseName) {
				do {
					let searchRange = NSRange(location: 0, length: (baseName as NSString).length)
					let ex = try NSRegularExpression(pattern: "(.*) [0-9]+", options: [.anchorsMatchLines])
					let match = ex.matches(in: baseName, options: .reportCompletion, range: searchRange).first
					
					if let match = match {
						let nextCount = count + 1
						let nextName = baseName.substring(with: match.range(at: 1))
						
						return shouldRename(nextName, count: nextCount)
					}
					
				} catch {}
				
				let nextCount = count
				let nextName = "\(baseName) \(nextCount)"
				
				return shouldRename(nextName, count: nextCount)
			}
			
			return baseName
		}
		
		if existingNames.count > 0 {
			return shouldRename(baseName)
		}
		
		return baseName
	}
	
}
