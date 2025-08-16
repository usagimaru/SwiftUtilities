//
//  Notify.swift
//
//  Created by usagimaru on 2023/02/09.
//

import Foundation

class Notify {
	
	/// オブザーバオブジェクト型
	typealias ObservationObject = NSObjectProtocol
	/// オブザーバID型
	typealias ObserverID = UUID
	
	/// オブザーバを格納する辞書
	private var observers = [ObserverID : ObservationObject]()
	
	/// 登録済みオブザーバの数
	var observerCount: Int {
		observers.count
	}
	
	deinit {
		removeAllObservers()
	}
	
	/// オブザーバを登録 (Closure)
	@discardableResult
	func receive(_ name: Notification.Name,
				 center: NotificationCenter = .default,
				 sender: Any?,
				 queue: OperationQueue? = .main,
				 perform: @escaping (_ notification: Notification) -> Void) -> ObserverID {
		let observer = center.addObserver(forName: name, object: sender, queue: queue) { (notification) in
			perform(notification)
		}
		let id = ObserverID()
		observers[id] = observer
		
		return id
	}
	
	/// オブザーバを登録 (Closure)
	@discardableResult
	func receive(_ type: any NotificationTypeDeclaration,
				 center: NotificationCenter = .default,
				 sender: Any?,
				 queue: OperationQueue? = .main,
				 perform: @escaping (_ notification: Notification) -> Void) -> ObserverID {
		receive(type.name, center: center, sender: sender, queue: queue, perform: perform)
	}
	
	/// オブザーバの登録済み状態を確認
	func isObserverRegistered(id: ObserverID) -> Bool {
		observers[id] != nil
	}
	
	/// オブザーバを削除
	func removeObserver(with id: ObserverID, center: NotificationCenter = .default) {
		if let observer = observers[id] {
			center.removeObserver(observer)
		}
		observers.removeValue(forKey: id)
	}
	
	/// すべてのオブザーバを削除
	func removeAllObservers() {
		observers.keys.forEach { id in
			removeObserver(with: id)
		}
	}
	
}

extension Notify {
	
	/// 通知を送信
	class func post(_ name: Notification.Name,
					center: NotificationCenter = .default,
					sender: Any?,
					userInfo: [AnyHashable : Any]? = nil) {
		center.post(name: name, object: sender, userInfo: userInfo)
	}
	
	/// 通知を送信
	class func post(_ type: any NotificationTypeDeclaration,
					center: NotificationCenter = .default,
					sender: Any?,
					userInfo: [AnyHashable : Any]? = nil) {
		center.post(name: type.name, object: sender, userInfo: userInfo)
	}
	
	/// オブザーバを登録 (Closure)
	@discardableResult
	class func receive(_ name: Notification.Name,
					   center: NotificationCenter = .default,
					   sender: Any?,
					   queue: OperationQueue? = .main,
					   perform: @escaping (_ notification: Notification) -> Void) -> ObservationObject {
		center.addObserver(forName: name, object: sender, queue: queue) { (notification) in
			perform(notification)
		}
	}
	
	/// オブザーバを登録 (Closure)
	@discardableResult
	class func receive(_ type: any NotificationTypeDeclaration,
					   center: NotificationCenter = .default,
					   sender: Any?,
					   queue: OperationQueue? = .main,
					   perform: @escaping (_ notification: Notification) -> Void) -> ObservationObject {
		center.addObserver(forName: type.name, object: sender, queue: queue) { (notification) in
			perform(notification)
		}
	}
	
	/// オブザーバを登録 (Selector)
	class func receive(_ name: Notification.Name,
					   center: NotificationCenter = .default,
					   sender: Any?,
					   observer: Any,
					   selector: Selector) {
		center.addObserver(observer, selector: selector, name: name, object: sender)
	}
	
	/// オブザーバを登録 (Selector)
	class func receive(_ type: any NotificationTypeDeclaration,
					   center: NotificationCenter = .default,
					   sender: Any?,
					   observer: Any,
					   selector: Selector) {
		center.addObserver(observer, selector: selector, name: type.name, object: sender)
	}
	
	/// オブザーバ削除
	class func remove(_ observer: Any,
					  name: Notification.Name,
					  center: NotificationCenter = .default,
					  sender: Any?) {
		center.removeObserver(observer, name: name, object: sender)
	}
	
	/// オブザーバ削除
	class func remove(_ observer: Any,
					  type: any NotificationTypeDeclaration,
					  center: NotificationCenter = .default,
					  sender: Any?) {
		center.removeObserver(observer, name: type.name, object: sender)
	}
	
	/// オブザーバ削除
	class func remove(_ observer: ObservationObject, center: NotificationCenter = .default) {
		center.removeObserver(observer)
	}
	
}

extension Notification {
	
	/// userInfo辞書から値を取り出す
	func userInfoObject<T>(for key: String) -> T? {
		userInfo?[key] as? T
	}
	
}


// MARK: - NotificationTypeDeclaration

/*
 Usage:
 First, declare your custom notification type names as enum-case. (e.g. enum is named `NotificationType` and any case declarations)
 
 ```
 enum CustomNotification: String, NotificationTypeDeclaration {
     case objectWillChangeState
     case objectDidChangeState
     case objectCancelled
 }
 ```
 
 
 To declare prefix, implement `prefix()` method which returns any name such as “NS” or an empty string.
 The default implementation returns a string like “MODULENAME.TYPENAME”.
 ```
 enum CustomNotification: String, NotificationTypeDeclaration {
     static func prefix() -> String {
         "PREFIX"
     }
 
     case objectWillChangeState
     case objectDidChangeState
     case objectCancelled
 }
 ```
 
 Then you can get a Notification.Name from these enum-cases.
 
 ```
 CustomNotification.objectWillChangeState.name // == Notification.Name("objectWillChangeState")
 CustomNotification.objectDidChangeState.name  // == Notification.Name("objectDidChangeState")
 ```
 */

typealias StringNotificationType = (any StringProtocol & NotificationTypeDeclaration)

protocol NotificationTypeDeclaration: CustomStringConvertible, RawRepresentable where RawValue == String {
	static func prefix() -> String
}

extension NotificationTypeDeclaration {
	
	static func prefix() -> String {
		// returns "MODULENAME.TYPENAME"
		String(reflecting: Self.self)
	}
	
	var name: Notification.Name {
		let prefix = Self.prefix()
		let dot = prefix.isEmpty ? "" : "."
		return Notification.Name("\(prefix)\(dot)\(self.rawValue)")
	}
	
	var description: String {
		name.rawValue
	}
	
	
	// MARK: -
	
	func post(center: NotificationCenter = .default,
			  sender: Any?,
			  userInfo: [AnyHashable : Any]? = nil) {
		center.post(name: self.name, object: sender, userInfo: userInfo)
	}
	
}


// MARK: - NotificationObservable

protocol NotificationObservable {
	
	var notificationObs: Notify { get set }
	/*
	 Implement this line on observable class to conform protocol:
	 
	 ```
	 internal var notificationObs = Notify()
	 ```
	 */
	
}

extension NotificationObservable {
	
	@discardableResult
	func receive(_ type: any NotificationTypeDeclaration,
				 center: NotificationCenter = .default,
				 sender: Any?,
				 queue: OperationQueue? = .main,
				 perform: @escaping (_ notification: Notification) -> Void) -> Notify.ObserverID {
		notificationObs.receive(type.name,
								center: center,
								sender: sender,
								queue: queue,
								perform: perform)
	}
	
	@discardableResult
	func receive(_ name: Notification.Name,
				 center: NotificationCenter = .default,
				 sender: Any?,
				 queue: OperationQueue? = .main,
				 perform: @escaping (_ notification: Notification) -> Void) -> Notify.ObserverID {
		notificationObs.receive(name,
								center: center,
								sender: sender,
								queue: queue,
								perform: perform)
	}
	
}
