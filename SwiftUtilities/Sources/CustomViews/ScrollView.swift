//
//  ScrollView.swift
//
//  Created by usagimaru on 2023/11/17.
//  Copyright © 2023 usagimaru.
//

import AppKit

extension Notification.Name {
	static let scrollViewDidScroll = Self("scrollViewDidScroll")
}

protocol ScrollViewEventDelegate: AnyObject {
	
	/// スクロール座標が変化した際に呼ばれる
	func scrollView(_ scrollView: ScrollView, didScroll newOffset: NSPoint)
	
}


/// delegate, closure, notification, subclassing 4通りでスクロールを検知
class ScrollView: NSScrollView {
	
	struct EventKeys {
		static let scrollView = "ScrollView"
		static let newOrigin = "newOrigin"
	}
	
	weak var eventDelegate: ScrollViewEventDelegate?
	
	var scrollOffset: NSPoint {
		self.contentView.bounds.origin
	}
	
	private var observation = Notify()
	
	
	// MARK: -
	
	override init(frame frameRect: NSRect) {
		super.init(frame: frameRect)
		_prepareEventReceivers()
	}
	
	required init?(coder: NSCoder) {
		super.init(coder: coder)
		_prepareEventReceivers()
	}
	
	private func _prepareEventReceivers() {
		// NSView.boundsDidChangeNotification に必要
		postsBoundsChangedNotifications = true
		
		// bounds（座標）が変化＝スクロールが生じた場合に反応
		observation.receive(NSView.boundsDidChangeNotification, sender: contentView) { [weak self] notification in
			guard let self else { return }
			
			let newOrigin = self.scrollOffset
			
			self.didScroll(newOrigin)
			self.scrollHandler?(newOrigin, self)
			self.eventDelegate?.scrollView(self, didScroll: newOrigin)
			
			Notify.post(.scrollViewDidScroll, sender: self, userInfo: [
				EventKeys.scrollView : self,
				EventKeys.newOrigin : newOrigin
			])
		}
	}
	
	/// スクロール座標が変化した際に呼ばれる
	func didScroll(_ newOrigin: NSPoint) {
		// サブクラスで実装可
	}
	
	private var scrollHandler: ((_ newOrigin: NSPoint, _ scrollView: ScrollView) -> Void)?
	
	/// スクロール座標が変化した際に呼ばれる
	func setScrollHandler(_ handler: @escaping (_ newOrigin: NSPoint, _ scrollView: ScrollView) -> Void) {
		scrollHandler = handler
	}
	
}
