//
//  NSWorkspace.swift
//
//  Created by usagimaru on 2023/07/22.
//

import Cocoa

extension NSWorkspace {
	
	/// ツールバーボタンに輪郭を表示するアクセシビリティオプションの状態を取得
	var _accessibilityDisplayShouldShowToolbarButtonShapes: Bool {
		NSWorkspace.shared.value(forKey: "accessibilityDisplayShouldShowToolbarButtonShapes") as? Bool ?? false
	}
	
}
