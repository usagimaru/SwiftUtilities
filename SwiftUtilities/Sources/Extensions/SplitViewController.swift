//
//  SplitViewController.swift
//
//  Created by usagimaru on 2024/03/09.
//  Copyright © 2024 usagimaru.
//

import Cocoa

protocol SplitViewControllerResizingPanes {
	
	var splitViewController: SplitViewController? { get set }
	
	func resizedSubviews(on splitViewController: SplitViewController)
	
}

@objc protocol SplitViewControllerDelegate: NSSplitViewDelegate {
	
	@objc optional func splitViewDidResizeSubviews(_ splitViewController: SplitViewController, isFinished: Bool)
	
}

class SplitViewController: NSSplitViewController {
	
	private var observations = [NSObjectProtocol]()
	
	struct SplitItemInfo<T: NSViewController> {
		let itemIndex: Int
		let item: NSSplitViewItem
		let viewController: T
	}
	
	deinit {
		observations.forEach {
			NotificationCenter.default.removeObserver($0)
		}
	}
	
	override func viewDidLoad() {
		super.viewDidLoad()
		
		if !(splitView is SplitView) {
			fatalError("Should set the class of splitView to `SplitView`. \(splitView) is not them.")
		}
		
		observations.forEach {
			NotificationCenter.default.removeObserver($0)
		}
		
		registerObservation(forName: NSSplitView.didResizeSubviewsNotification, object: splitView) { [weak self] notification in
			guard let self else { return }
			
			self.splitViewItems.forEach { item in
				if let vc = item.viewController as? SplitViewControllerResizingPanes {
					vc.resizedSubviews(on: self)
				}
			}
			
			(splitView.delegate as? SplitViewControllerDelegate)?.splitViewDidResizeSubviews?(self, isFinished: false)
			splitViewDidResizeSubviews(false)
		}
		
		registerObservation(forName: .splitViewDidEndLiveResize, object: splitView) { [weak self] notification in
			guard let self else { return }
			(splitView.delegate as? SplitViewControllerDelegate)?.splitViewDidResizeSubviews?(self, isFinished: true)
			splitViewDidResizeSubviews(true)
		}
	}
	
	private func registerObservation(forName name: NSNotification.Name?,
									 object obj: Any?,
									 queue: OperationQueue? = .main,
									 using block: @escaping (Notification) -> Void)
	{
		
		let observation = NotificationCenter.default.addObserver(forName: name,
																 object: obj,
																 queue: queue,
																 using: block)
		observations.append(observation)
	}
	
	func splitViewDidResizeSubviews(_ isFinished: Bool) {
		// Implement on subclass
	}
	
	
	// MARK: -
	
	/// Get the first NSSplitViewItem with a class
	func firstItemForViewControllerClass(_ class: AnyClass) -> NSSplitViewItem? {
		splitViewItems.first { item in
			type(of: item.viewController) == `class`
		}
	}
	
	/// Get the first SplitItemInfo of a pane with the specific view controller type
	func firstPane<T: NSViewController>() -> SplitItemInfo<T>? {
		if let item = firstItemForViewControllerClass(T.self),
		   let index = splitViewItems.firstIndex(of: item),
		   let vc = item.viewController as? T
		{
			return SplitItemInfo<T>(itemIndex: index, item: item, viewController: vc)
		}
		return nil
	}
	
	// MARK: -
	
	// これを実装するとSplitViewの生成処理が壊れるので実装してはいけない
//	override func splitViewWillResizeSubviews(_ notification: Notification) {
//		super.splitViewWillResizeSubviews(notification)
//	}
	
	// これは問題なく機能するようだが、will–の方がバギーなため、念の為 NSSplitView.didResizeSubviewsNotification を受信して対処することにする
//	override func splitViewDidResizeSubviews(_ notification: Notification) {
//		super.splitViewDidResizeSubviews(notification)
//		(splitView.delegate as? SplitViewControllerDelegate)?.splitViewDidResizeSubviews?(self, isFinished: false)
//	}
	
}


// MARK: -

extension Notification.Name {
	
	static let splitViewWillStartLiveResize = Self("SplitView.splitViewWillStartLiveResize")
	static let splitViewDidEndLiveResize = Self("SplitView.splitViewDidEndLiveResize")
	
}

class SplitView: NSSplitView {
	
	@IBInspectable var customDividerThickness: CGFloat = -1
	
	override var dividerThickness: CGFloat {
		if customDividerThickness >= 0 {
			return customDividerThickness
		}
		return super.dividerThickness
	}
	
	override func viewWillStartLiveResize() {
		super.viewWillStartLiveResize()
		Notify.post(.splitViewWillStartLiveResize, sender: self)
	}
	
	override func viewDidEndLiveResize() {
		super.viewDidEndLiveResize()
		Notify.post(.splitViewDidEndLiveResize, sender: self)
	}
	
//	func searchDividerView() -> [NSView] {
//		let dividers = subviews.compactMap {
//			type(of: $0) == NSClassFromString("NSSplitDividerView") ? $0 : nil
//		}.sorted { v1, v2 in
//			if self.isVertical {
//				return v1.frame.minY > v2.frame.minY
//			}
//			return v1.frame.minX < v2.frame.minX
//		}
//		return dividers
//	}
	
	func doubleClicked(_ event: NSEvent) {
		// Implement on subclass
	}
	
	override func mouseDown(with event: NSEvent) {
		if event.clickCount == 2 {
			doubleClicked(event)
		}
		super.mouseDown(with: event)
	}
	
}
