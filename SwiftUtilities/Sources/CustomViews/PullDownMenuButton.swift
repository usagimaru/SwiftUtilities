//
//  PullDownMenuButton.swift
//
//  Created by usagimaru on 2021/05/28.
//

import Cocoa
import SnapKit
import NibInstantiater

@objc protocol PullDownButtonDelegate: AnyObject {
	@objc optional func pullDownMenuButtonWillOpenMenu(_ button: PullDownMenuButton)
	@objc optional func pullDownMenuButtonDidOpenMenu(_ button: PullDownMenuButton)
	
	@objc optional func customMenuOfPullDownMenuButton(_ button: PullDownMenuButton) -> NSMenu?
}

class PullDownMenuButton: NSControl, NSMenuDelegate, NibInstantiatable {
	
	weak var delegate: PullDownButtonDelegate?
	
	@IBOutlet var imageView: NSImageView?
	@IBOutlet var menuIndicator: NSImageView?
	@IBOutlet var label: NSTextField?
	@IBOutlet var stackView: NSStackView! { didSet {
		self.stackViewDefaultSpacing = stackView.spacing
	}}
	
	private var isLastFirstResponder: Bool = false
	private var stackViewDefaultSpacing: CGFloat!
	private(set) var isMenuOpened: Bool = false
	
	var drawsFocusRingWhileMenuIsOpened: Bool = false
	
	var showsMenuIndicator: Bool = true { didSet {
		self.menuIndicator?.isHidden = !showsMenuIndicator
		invalidateIntrinsicContentSize()
	}}
	
	var showsIcon: Bool = true { didSet {
		self.imageView?.isHidden = !showsIcon
		invalidateIntrinsicContentSize()
	}}
	
	var showsLabel: Bool = false { didSet {
		self.label?.isHidden = !showsLabel
		self.stackView?.spacing = showsLabel ? self.stackViewDefaultSpacing : 0
		invalidateIntrinsicContentSize()
	}}
	
	var title: String = "" { didSet {
		self.label?.stringValue = title
	}}
	
	@IBInspectable var contentTintColor: NSColor? = .labelColor { didSet {
		self.imageView?.contentTintColor = contentTintColor
		self.menuIndicator?.contentTintColor = contentTintColor
		self.label?.textColor = contentTintColor
	}}
	
	
	// MARK: -
	
	override init(frame frameRect: NSRect) {
		super.init(frame: frameRect)
		_init()
	}
	
	required init?(coder: NSCoder) {
		super.init(coder: coder)
		_init()
	}
	
	private func _init() {
		loadOwnedNib()
#if DEBUG
		//self.setBorder(1, color: .red)
#endif
	}
	override func awakeFromNib() {
		super.awakeFromNib()
		
		showsMenuIndicator = Bool(showsMenuIndicator)
		showsIcon = Bool(showsIcon)
		showsLabel = Bool(showsLabel)
	}
	
	override var isHighlighted: Bool { didSet {
		// ハイライトカラーを反映
		let highlightedColor = self.contentTintColor?.withSystemEffect(.pressed)
		let currentColor = self.isHighlighted ? highlightedColor : contentTintColor
		
		self.imageView?.contentTintColor = currentColor
		self.imageView?.isHighlighted = self.isHighlighted
		
		self.menuIndicator?.contentTintColor = currentColor
		self.menuIndicator?.isHighlighted = self.isHighlighted
		
		self.label?.textColor = currentColor
		self.label?.isHighlighted = self.isHighlighted
	}}
	
	
	// MARK: -
	
	/// Space key などアクセシビリティ関係操作で呼ばれることがある
	override func performClick(_ sender: Any?) {
		super.performClick(sender)
		
		showMenu()
	}
	
	override func mouseDown(with event: NSEvent) {
		if !bounds.contains(convert(event.locationInWindow, from: nil)) {
			return
		}
		
		// メニューを展開
		showMenu()
		
		// mouseDown() の実行を先に行うと、self.menu の展開が mouseUp() まで遅れる
		// super.mouseDown(with: event)
	}
	
	/// メニューを展開
	private func showMenu() {
		let position = NSPoint(x: -1, y: -2)
		showMenu(position)
	}
	
	/// メニューを展開
	func showMenu(_ position: NSPoint = .zero) {
		guard let window = self.window
		else { return }
		
		self.isLastFirstResponder = window.firstResponder == self
		
		// 直前に First Responder なら、superview に一時退避（Focus Ringを外すため）
		if self.isLastFirstResponder, !self.drawsFocusRingWhileMenuIsOpened {
			window.makeFirstResponder(superview)
		}
		
		if let menu = (self.delegate?.customMenuOfPullDownMenuButton?(self) ?? self.menu) {
			menu.delegate = self
			self.delegate?.pullDownMenuButtonWillOpenMenu?(self)
			
			DispatchQueue.main.async {
				self.isHighlighted = true
			}
			
			var menuLocation = convert(NSPoint(x: position.x, y: self.frame.origin.y + position.y), to: nil)
			
			// メニューがスクリーンからはみ出るようなら位置調整
			if let screen = window.screen {
				let locationInScreen = window.convertPoint(toScreen: menuLocation)
				if locationInScreen.x + menu.size.width > screen.frame.width {
					menuLocation.x = convert(self.frame.origin, to: nil).x - menu.size.width + 8
				}
			}
			
			menuLocation.y -= self.frame.height / 2
			
			let e = NSEvent.mouseEvent(with: .leftMouseDown,
									   location: menuLocation,
									   modifierFlags: NSEvent.ModifierFlags(),
									   timestamp: Date().timeIntervalSince1970,
									   windowNumber: window.windowNumber,
									   context: nil,
									   eventNumber: 0,
									   clickCount: 0,
									   pressure: 0)!
			NSMenu.popUpContextMenu(menu, with: e, for: self)
			
			self.delegate?.pullDownMenuButtonDidOpenMenu?(self)
		}
	}
	
	override func menu(for _: NSEvent) -> NSMenu? {
		nil
	}
	
	
	// MARK: -
	
	/// 固定ラベル幅を設定
	func setFixedLabelWidth(_ width: CGFloat, greaterThanOrEquals: Bool = false) {
		self.label?.snp.remakeConstraints { make in
			if greaterThanOrEquals {
				make.width.equalTo(width)
			}
			else {
				make.width.greaterThanOrEqualTo(width)
			}
		}
	}
	
	/// 固定ラベル幅を解除
	func setFlexibleLabelWidth() {
		self.label?.snp.removeConstraints()
	}
	
	/// ラベル用の文字列幅を計算
	func calculateLabelWidth(_ string: String) -> CGFloat {
		if let label = self.label {
			let size = string.size(with: label.font!)
			return ceil(size.width)
		}
		return 0
	}
	
	/// ラベルに等幅数字を適用
	func setMonospacedDigitFont() {
		let font = NSFont.monospacedDigitSystemFont(ofSize: NSFont.systemFontSize, weight: .regular)
		self.label?.font = font
	}
	
	/// ラベルのフォントをシステムフォントにする
	func setRegularFont() {
		let font = NSFont.systemFont(ofSize: NSFont.systemFontSize)
		self.label?.font = font
	}
	
	
	// MARK: - NSMenuDelegate
	
	func menuWillOpen(_ menu: NSMenu) {
		if menu == self.menu {
			self.isMenuOpened = true
		}
	}
	
	func menuDidClose(_ menu: NSMenu) {
		if menu == self.menu {
			self.isMenuOpened = false
			self.isHighlighted = false
			
			// First Responderに戻してFocus Ringを再表示
			if self.isLastFirstResponder, !self.drawsFocusRingWhileMenuIsOpened {
				self.window?.makeFirstResponder(self)
			}
		}
	}
	
}
