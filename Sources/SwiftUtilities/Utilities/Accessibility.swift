//
//  Accessibility.swift
//
//  アクセシビリティ設定への横断アクセスを集約する。アニメーション実装は原則ここを参照してモーション軽減を尊重する。
//

import Cocoa
import SwiftUI


/// アクセシビリティ設定の参照点
public enum Accessibility {

	/// システムの「視差効果を減らす（Reduce Motion）」が有効かどうか
	public static var isMotionReduced: Bool {
		NSWorkspace.shared.accessibilityDisplayShouldReduceMotion
	}

	/// システムの「透明度を下げる（Reduce Transparency）」が有効かどうか
	public static var isTransparencyReduced: Bool {
		NSWorkspace.shared.accessibilityDisplayShouldReduceTransparency
	}

	/// 呼び出し側の要求とモーション軽減設定を合成し、モーション（アニメーション）の可否を返す。モーション軽減が有効なら false を返す。
	public static func allowsMotion(_ flag: Bool = true) -> Bool {
		flag && !isMotionReduced
	}
	
}


public extension View {

	/// モーション軽減が有効なときにアニメーションを無効化する `animation(_:value:)`。
	/// 各ビューで `@Environment(\.accessibilityReduceMotion)` を宣言せずに済む。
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
