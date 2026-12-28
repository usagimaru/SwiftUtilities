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
	
	/// A bridged NSString is Unicode-normalized on every comparison and hashing, so convert it to a native Swift string (for performance)
	nonisolated var nativeString: String {
		var string = self
		string.makeContiguousUTF8()
		return string
	}

	/// Collapses consecutive whitespace and joins multiple lines into a single line
	func singleLineText(separator: String = " – ") -> String {
		components(separatedBy: .newlines)
			.map { line in
				line.components(separatedBy: .whitespaces)
					.filter { !$0.isEmpty }
					.joined(separator: " ")
			}
			.filter { !$0.isEmpty }
			.joined(separator: separator)
	}

	/// substringing in NSString and NSRange
	func substring(with range: NSRange) -> String {
		(self as NSString).substring(with: range)
	}
	
	/// Makes a sequentially numbered name
	/// - Parameters:
	///   - baseName: Base string
	///   - existingNames: Existing names
	///   - strippingSuffix: If true and baseName is already numbered (e.g. "Doc 2"), strips the suffix and searches from the original series
	/// - Returns: Name with a sequential number suffix
	static func sequencedName(with baseName: String,
							  existingNames: [String],
							  strippingSuffix: Bool = false) -> String
	{
		let resolvedBase: String
		if strippingSuffix {
			// Strips the trailing " number" (e.g. "Doc 2" → "Doc")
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
