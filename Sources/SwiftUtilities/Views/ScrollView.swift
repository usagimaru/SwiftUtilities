//
//  ScrollView.swift
//
//  Created by usagimaru on 2023/11/17.
//  Copyright © 2023 usagimaru.
//

import AppKit

public extension Notification.Name {
	// "ModuleName.ScrollView" → "ModuleName"
	static let scrollViewDidScroll = Self("\(String(reflecting: ScrollView.self).prefix { $0 != "." }).scrollViewDidScroll")
}

public protocol ScrollViewEventDelegate: AnyObject {
	
	/// Called when the scroll position changes
	func scrollView(_ scrollView: ScrollView, didScroll newOffset: NSPoint)
	
}


/// Detects scrolling in 4 ways: delegate, closure, notification, subclassing
open class ScrollView: NSScrollView {
	
	public struct EventKeys {
		public static let scrollView = "ScrollView"
		public static let newOrigin = "newOrigin"
	}
	
	public weak var eventDelegate: ScrollViewEventDelegate?
	
	public var scrollOffset: NSPoint {
		self.contentView.bounds.origin
	}
	
	/// Whether to post `scrollViewDidScroll` on each scroll. Disabled by default, so set true to receive the notification.
	open var postsScrollNotifications: Bool = false

	open override var contentView: NSClipView {
		didSet {
			observeContentView()
		}
	}

	private var observation = Notify()
	private var contentViewObserverID: Notify.ObserverID?
	
	
	// MARK: -
	
	public override init(frame frameRect: NSRect) {
		super.init(frame: frameRect)
		observeContentView()
	}
	
	public required init?(coder: NSCoder) {
		super.init(coder: coder)
		observeContentView()
	}
	
	private func observeContentView() {
		// The observer is bound to a specific content view, so re-register it when the content view is replaced
		if let contentViewObserverID {
			observation.removeObserver(with: contentViewObserverID)
		}
		
		// Responds when bounds change, i.e. when scrolling occurs
		contentViewObserverID = observation.receive(NSView.boundsDidChangeNotification, sender: contentView) { [weak self] notification in
			guard let self else { return }
			
			let newOrigin = self.scrollOffset
			
			self.didScroll(newOrigin)
			self.scrollHandler?(newOrigin, self)
			self.eventDelegate?.scrollView(self, didScroll: newOrigin)
			
			if self.postsScrollNotifications {
				Notify.post(.scrollViewDidScroll, sender: self, userInfo: [
					EventKeys.scrollView : self,
					EventKeys.newOrigin : newOrigin
				])
			}
		}
	}
	
	/// Called when the scroll position changes
	open func didScroll(_ newOrigin: NSPoint) {
		// Can be implemented in subclasses
	}
	
	private var scrollHandler: ((_ newOrigin: NSPoint, _ scrollView: ScrollView) -> Void)?
	
	/// Called when the scroll position changes
	public func setScrollHandler(_ handler: @escaping (_ newOrigin: NSPoint, _ scrollView: ScrollView) -> Void) {
		scrollHandler = handler
	}
	
}
