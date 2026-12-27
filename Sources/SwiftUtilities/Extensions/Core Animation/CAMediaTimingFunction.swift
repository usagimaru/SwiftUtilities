//
//  CAMediaTimingFunction.swift
//
//  Created by usagimaru on 2025/03/17.
//

import QuartzCore

public extension CAMediaTimingFunction {

	static func easeInQuart() -> CAMediaTimingFunction {
		return CAMediaTimingFunction(controlPoints: 0.5, 0, 0.75, 0)
	}
	static func easeOutQuart() -> CAMediaTimingFunction {
		return CAMediaTimingFunction(controlPoints: 0.25, 1, 0.5, 1)
	}
	static func easeInOutQuart() -> CAMediaTimingFunction {
		return CAMediaTimingFunction(controlPoints: 0.76, 0, 0.24, 1)
	}

	static func easeInQuint() -> CAMediaTimingFunction {
		return CAMediaTimingFunction(controlPoints: 0.64, 0, 0.78, 0)
	}
	static func easeOutQuint() -> CAMediaTimingFunction {
		return CAMediaTimingFunction(controlPoints: 0.22, 1, 0.36, 1)
	}
	static func easeInOutQuint() -> CAMediaTimingFunction {
		return CAMediaTimingFunction(controlPoints: 0.83, 0, 0.17, 1)
	}

	static func easeInExpo() -> CAMediaTimingFunction {
		return CAMediaTimingFunction(controlPoints: 0.7, 0, 0.84, 0)
	}
	static func easeOutExpo() -> CAMediaTimingFunction {
		return CAMediaTimingFunction(controlPoints: 0.19, 1, 0.22, 1)
	}
	static func easeInOutExpo() -> CAMediaTimingFunction {
		return CAMediaTimingFunction(controlPoints: 0.87, 0, 0.13, 1)
	}

	static func easeInCirc() -> CAMediaTimingFunction {
		return CAMediaTimingFunction(controlPoints: 0.55, 0, 1, 0.45)
	}
	static func easeOutCirc() -> CAMediaTimingFunction {
		return CAMediaTimingFunction(controlPoints: 0, 0.55, 0.45, 1)
	}
	static func easeInOutCirc() -> CAMediaTimingFunction {
		return CAMediaTimingFunction(controlPoints: 0.85, 0, 0.15, 1)
	}
	
}
