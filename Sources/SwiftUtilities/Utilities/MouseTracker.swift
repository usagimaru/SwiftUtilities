//
//  MouseTracker.swift
//
//  Created by usagimaru on 2023/11/21.
//  Copyright © 2023 usagimaru.
//

import Cocoa

/* Usage:
 
 class MyView: NSView, MouseTrackable {
	var mouseTrackingArea: NSTrackingArea?
 
	override func updateTrackingAreas() {
		super.updateTrackingAreas()
		setupMouseTrackingArea()
	}
 }
 */


public protocol MouseTrackable: NSView {

	var mouseTrackingArea: NSTrackingArea? { get set }

}

public extension MouseTrackable {

	/// NSTrackingAreaをセットアップ
	func setupMouseTrackingArea(_ rect: NSRect = .zero,
								options: NSTrackingArea.Options = [
									.activeAlways,
									.mouseEnteredAndExited,
									.mouseMoved,
									.inVisibleRect,
									.enabledDuringMouseDrag
								])
	{
		removeMouseTrackingArea()

		/*
		 - activeAlways: 常に検知
		 - activeInKeyWindow: 関連付けられたビューがキーウインドウ内にある場合
		 - mouseEnteredAndExited: mouseEntered, mouseExited を要求
		 - mouseMoved: mouseMoved を要求
		 - assumeInside: マウスカーソルが最初にトラッキング領域を離れた際に最初のメッセージを通知するよう要求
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

	/// NSTrackingAreaを除去
	func removeMouseTrackingArea() {
		if let mouseTrackingArea {
			removeTrackingArea(mouseTrackingArea)
			self.mouseTrackingArea = nil
		}
	}

}
