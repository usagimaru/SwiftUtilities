//
//  CGPath.swift
//
//  Created by usagimaru on 2023/07/31.
//

import CoreGraphics
import Foundation

public extension CGPath {
	
	func outlined(width lineWidth: CGFloat,
				  lineCap: CGLineCap = .round,
				  lineJoin: CGLineJoin = .round,
				  miterLimit: CGFloat = 0,
				  transform: CGAffineTransform = .identity) -> CGPath {
		copy(strokingWithWidth: lineWidth, lineCap: lineCap, lineJoin: lineJoin, miterLimit: miterLimit, transform: transform)
	}
	
	func transformed(_ transform: CGAffineTransform) -> CGPath? {
		var t = transform
		return copy(using: &t)
	}
	
}

public extension CGMutablePath {
	
	static func line(from: CGPoint, to: CGPoint) -> CGMutablePath {
		let path = CGMutablePath()
		path.move(to: from)
		path.addLine(to: to)
		return path
	}
	
}

public extension CGAffineTransform {
	
	static func rotation(_ radian: CGFloat, centerPoint p: CGPoint) -> CGAffineTransform {
		// To rotate around the origin P:
		// 1. Translate to P
		// 2. Apply the rotation
		// 3. Translate to -P
		// https://stackoverflow.com/questions/13738364/rotate-cgpath-without-changing-its-position
		
		var transform = CGAffineTransformIdentity
		transform = transform.translatedBy(x: p.x, y: p.y)
		transform = transform.rotated(by: radian)
		transform = transform.translatedBy(x: -p.x, y: -p.y)
		return transform
	}
	
}
