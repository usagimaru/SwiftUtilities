//
//  NSImage.swift
//
//  Created by usagimaru on 2022/10/28.
//

import Cocoa

public extension NSImage {
	
	func tinted(_ tintColor: NSColor) -> NSImage {
		if self.isTemplate == false {
			return self
		}
		
		let image = self.copy() as! NSImage
		image.lockFocus()
		
		tintColor.set()
		
		let imageRect = NSRect(origin: .zero, size: image.size)
		imageRect.fill(using: .sourceIn)
		
		image.unlockFocus()
		image.isTemplate = false
		
		return image
	}
	
	func cgImage() -> CGImage? {
		cgImage(forProposedRect: nil, context: nil, hints: nil)
	}
	
	/// Resizes an NSImage made from SF Symbols
	func resizeSymbolImage(_ newSize: NSSize) -> NSImage? {
		var imageRect = NSRect(x: 0, y: 0, width: newSize.width, height: newSize.height)
		let cgImage = cgImage(forProposedRect: &imageRect,
							  context: nil,
							  hints: nil)
		if let cgImage {
			return NSImage(cgImage: cgImage, size: newSize)
		}
		return nil
	}
	
	/// Resizes an NSImage made from SF Symbols
	func resizeSymbolImage(_ newSize: CGFloat) -> NSImage? {
		let longSide = max(self.size.width, self.size.height)
		let scale = newSize / longSide
		
		let targetSize = NSSize(width: self.size.width * scale, height: self.size.height * scale)
		var imageRect = NSRect(x: 0, y: 0, width: targetSize.width, height: targetSize.height)
		let cgImage = cgImage(forProposedRect: &imageRect,
							  context: nil,
							  hints: nil)
		if let cgImage {
			return NSImage(cgImage: cgImage, size: targetSize)
		}
		return nil
	}
	
	static func systemSymbolName(_ name: String, accessibilityDescription: String? = nil, imageSize: CGFloat) -> NSImage? {
		let image = NSImage(systemSymbolName: name, accessibilityDescription: accessibilityDescription)
		return image?.resizeSymbolImage(imageSize)
	}
	
}

public extension NSBitmapImageRep {
	var png: Data? { representation(using: .png, properties: [:]) }
}

public extension Data {
	var bitmap: NSBitmapImageRep? { NSBitmapImageRep(data: self) }
}

public extension NSImage {
	var png: Data? { tiffRepresentation?.bitmap?.png }
}
