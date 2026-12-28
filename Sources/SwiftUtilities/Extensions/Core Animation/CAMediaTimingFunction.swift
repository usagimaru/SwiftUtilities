//
//  CAMediaTimingFunction.swift
//
//  Created by usagimaru on 2025/03/17.
//

import QuartzCore

public extension CAMediaTimingFunction {

	// Sine
	static func easeInSine() -> CAMediaTimingFunction {
		.init(controlPoints: 0.12, 0, 0.39, 0)
	}
	static func easeOutSine() -> CAMediaTimingFunction {
		.init(controlPoints: 0.61, 1, 0.88, 1)
	}
	static func easeInOutSine() -> CAMediaTimingFunction {
		.init(controlPoints: 0.37, 0, 0.63, 1)
	}

	// Quad
	static func easeInQuad() -> CAMediaTimingFunction {
		.init(controlPoints: 0.11, 0, 0.5, 0)
	}
	static func easeOutQuad() -> CAMediaTimingFunction {
		.init(controlPoints: 0.5, 1, 0.89, 1)
	}
	static func easeInOutQuad() -> CAMediaTimingFunction {
		.init(controlPoints: 0.45, 0, 0.55, 1)
	}

	// Cubic
	static func easeInCubic() -> CAMediaTimingFunction {
		.init(controlPoints: 0.32, 0, 0.67, 0)
	}
	static func easeOutCubic() -> CAMediaTimingFunction {
		.init(controlPoints: 0.33, 1, 0.68, 1)
	}
	static func easeInOutCubic() -> CAMediaTimingFunction {
		.init(controlPoints: 0.65, 0, 0.35, 1)
	}

	// Quart
	static func easeInQuart() -> CAMediaTimingFunction {
		.init(controlPoints: 0.5, 0, 0.75, 0)
	}
	static func easeOutQuart() -> CAMediaTimingFunction {
		.init(controlPoints: 0.25, 1, 0.5, 1)
	}
	static func easeInOutQuart() -> CAMediaTimingFunction {
		.init(controlPoints: 0.76, 0, 0.24, 1)
	}

	// Quint
	static func easeInQuint() -> CAMediaTimingFunction {
		.init(controlPoints: 0.64, 0, 0.78, 0)
	}
	static func easeOutQuint() -> CAMediaTimingFunction {
		.init(controlPoints: 0.22, 1, 0.36, 1)
	}
	static func easeInOutQuint() -> CAMediaTimingFunction {
		.init(controlPoints: 0.83, 0, 0.17, 1)
	}

	// Expo
	static func easeInExpo() -> CAMediaTimingFunction {
		.init(controlPoints: 0.7, 0, 0.84, 0)
	}
	static func easeOutExpo() -> CAMediaTimingFunction {
		.init(controlPoints: 0.16, 1, 0.3, 1)
	}
	static func easeInOutExpo() -> CAMediaTimingFunction {
		.init(controlPoints: 0.87, 0, 0.13, 1)
	}

	// Circ
	static func easeInCirc() -> CAMediaTimingFunction {
		.init(controlPoints: 0.55, 0, 1, 0.45)
	}
	static func easeOutCirc() -> CAMediaTimingFunction {
		.init(controlPoints: 0, 0.55, 0.45, 1)
	}
	static func easeInOutCirc() -> CAMediaTimingFunction {
		.init(controlPoints: 0.85, 0, 0.15, 1)
	}

	// Back
	static func easeInBack() -> CAMediaTimingFunction {
		.init(controlPoints: 0.36, 0, 0.66, -0.56)
	}
	static func easeOutBack() -> CAMediaTimingFunction {
		.init(controlPoints: 0.34, 1.56, 0.64, 1)
	}
	static func easeInOutBack() -> CAMediaTimingFunction {
		.init(controlPoints: 0.68, -0.6, 0.32, 1.6)
	}
	
}
