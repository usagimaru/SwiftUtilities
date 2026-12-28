//
//  Accessibility.swift
//
//  Centralizes access to accessibility settings. Animation code should refer to this to respect Reduce Motion.
//

import Cocoa
import SwiftUI


/// Access point for accessibility settings
public enum Accessibility {

	/// Whether the system Reduce Motion setting is enabled
	public static var isMotionReduced: Bool {
		NSWorkspace.shared.accessibilityDisplayShouldReduceMotion
	}

	/// Whether the system Reduce Transparency setting is enabled
	public static var isTransparencyReduced: Bool {
		NSWorkspace.shared.accessibilityDisplayShouldReduceTransparency
	}

	/// Combines the caller's request with the Reduce Motion setting and returns whether to animate. Returns false if Reduce Motion is enabled.
	public static func allowsMotion(_ flag: Bool = true) -> Bool {
		flag && !isMotionReduced
	}
	
}


public extension View {

	/// `animation(_:value:)` that disables the animation when Reduce Motion is enabled.
	/// No need to declare `@Environment(\.accessibilityReduceMotion)` in each view.
	func animation<V: Equatable>(reducible animation: Animation?, value: V) -> some View {
		modifier(ReducibleAnimationModifier(animation: animation, value: value))
	}
}


private struct ReducibleAnimationModifier<V: Equatable>: ViewModifier {

	@Environment(\.accessibilityReduceMotion) private var reduceMotion

	let animation: Animation?
	let value: V

	func body(content: Content) -> some View {
		content.animation(reduceMotion ? nil : animation, value: value)
	}
}
