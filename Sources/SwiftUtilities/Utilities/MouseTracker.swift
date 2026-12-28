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

	/// Sets up NSTrackingArea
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
		 - activeAlways: Always tracks
		 - activeInKeyWindow: Tracks when the associated view is in the key window
		 - mouseEnteredAndExited: Requests mouseEntered, mouseExited
		 - mouseMoved: Requests mouseMoved
		 - assumeInside: Requests the first message when the mouse cursor first leaves the tracking area
		 - inVisibleRect: Matches the tracking area to the view's visible rect
		 - enabledDuringMouseDrag: Requests mouseEntered, mouseExited when dragging into and out of the tracking area
		 */
		let trackingArea = NSTrackingArea(rect: rect,
										  options: options,
										  owner: self,
										  userInfo: nil)
		addTrackingArea(trackingArea)
		mouseTrackingArea = trackingArea
	}

	/// Removes NSTrackingArea
	func removeMouseTrackingArea() {
		if let mouseTrackingArea {
			removeTrackingArea(mouseTrackingArea)
			self.mouseTrackingArea = nil
		}
	}

}
