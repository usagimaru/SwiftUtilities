//
//  MouseTracker.swift
//
//  Created by usagimaru on 2023/11/21.
//  Copyright © 2023 usagimaru.
//

import Cocoa

protocol MouseTracker: NSView {
	
	var mouseTrackingArea: NSTrackingArea? { get set }
	
	func resetTrackingArea(_ options: NSTrackingArea.Options)
	func removeTrackingArea()
	
}

extension MouseTracker {
	
	func removeTrackingArea() {
		if let mouseTrackingArea {
			removeTrackingArea(mouseTrackingArea)
		}
	}
	
	func resetTrackingArea(_ rect: NSRect = .zero, options: NSTrackingArea.Options = [
		.activeAlways,
		.mouseEnteredAndExited,
		.mouseMoved,
		.inVisibleRect,
		.enabledDuringMouseDrag
	]) {
		removeTrackingArea()
		
		/*
		 - activeAlways: 常に検知
		 - activeInKeyWindow: 関連付けられたビューがキーウインドウ内にある場合
		 - mouseEnteredAndExited: mouseEntered, mouseExited をリクエスト
		 - mouseMoved: mouseMoved をリクエスト
		 - assumeInside: マウスカーソルが最初にトラッキング領域を離れた際に、最初のメッセージを通知するようリクエスト
		 - inVisibleRect: トラッキング領域をビューの矩形サイズに一致させる
		 - enabledDuringMouseDrag: トラッキング領域に出入りするようにドラッグすると mouseEntered mouseExited が呼ばれるように要求
		 */
		let trackingArea = NSTrackingArea(rect: rect,
										  options: options,
										  owner: self,
										  userInfo: nil)
		addTrackingArea(trackingArea)
		mouseTrackingArea = trackingArea
	}
	
}
