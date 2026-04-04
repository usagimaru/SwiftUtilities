//
//  Notify.swift
//
//  Created by usagimaru on 2023/02/09.
//

import Foundation
import Synchronization

class Notify {

	/// オブザーバオブジェクト型
	typealias ObservationObject = NSObjectProtocol
	/// オブザーバID型
	typealias ObserverID = UUID

	/// オブザーバ登録情報（Mutexで保護されるため @unchecked Sendable）
	private struct ObserverEntry: @unchecked Sendable {
		let observer: ObservationObject
		let center: NotificationCenter
	}

	/// オブザーバを格納するスレッドセーフな辞書
	private let state = Mutex([ObserverID : ObserverEntry]())

	/// 登録済みオブザーバの数
	var observerCount: Int {
		state.withLock { $0.count }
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
		let observer = center.addObserver(forName: name, object: sender, queue: queue, using: perform)
		let id = ObserverID()
		state.withLock { observers in
			observers[id] = ObserverEntry(observer: observer, center: center)
		}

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
		state.withLock { $0[id] != nil }
	}

	/// オブザーバを削除
	func removeObserver(with id: ObserverID) {
		let entry = state.withLock { observers in
			observers.removeValue(forKey: id)
		}
		if let entry {
			entry.center.removeObserver(entry.observer)
		}
	}

	/// すべてのオブザーバを削除
	func removeAllObservers() {
		let entries = state.withLock { observers in
			let copy = observers
			observers.removeAll()
			return copy
		}
		entries.values.forEach { entry in
			entry.center.removeObserver(entry.observer)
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
 enum Notification: String, NotificationTypeDeclaration {
     case objectWillChangeState
     case objectDidChangeState
     case objectCancelled
 }
 ```


 To declare prefix, implement `prefix()` method which returns any name such as "NS" or an empty string.
 The default implementation returns a string like "TYPENAME" (module name excluded).
 ```
 enum Notification: String, NotificationTypeDeclaration {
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

protocol NotificationTypeDeclaration: CustomStringConvertible, RawRepresentable where RawValue == String {
	static func prefix() -> String
}

extension NotificationTypeDeclaration {

	static func prefix() -> String {
		// "ModuleName.OuterType.EnumType" → "OuterType.EnumType"
		let full = String(reflecting: Self.self)
		if let dotIndex = full.firstIndex(of: ".") {
			return String(full[full.index(after: dotIndex)...])
		}
		return full
	}

	var name: Notification.Name {
		let prefix = Self.prefix()
		let dot = prefix.isEmpty ? "" : "."
		return Notification.Name("\(prefix)\(dot)\(self.rawValue)")
	}

	var description: String {
		name.rawValue
	}

}


// MARK: - NotificationObservable

protocol NotificationObservable: AnyObject {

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

	func removeObserver(with id: Notify.ObserverID) {
		notificationObs.removeObserver(with: id)
	}

	func removeAllObservers() {
		notificationObs.removeAllObservers()
	}

}
