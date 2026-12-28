//
//  Notify.swift
//
//  Created by usagimaru on 2023/02/09.
//

import Foundation
import Synchronization

/*
 Usage:
 The closure is called on the main queue.

 ```
 let notificationObs = Notify()

 notificationObs.receive(AppNotification.didChange) { [weak self] notification in
     self?.reload()
 }

 Notify.post(AppNotification.didChange)
 ```

 When is `[weak self]` needed?
 - `notificationObs.receive { ... }` (calling `receive` on a `Notify` object directly):
   Needed if the closure uses `self`. A strong `self` makes a retain cycle (self → Notify → observer → closure → self),
   so the observer is never removed.
 - `receive { owner, notification in ... }` (via `NotificationObservable`):
   Not needed. Use `owner` instead of `self`. Writing `self` in the closure still makes a retain cycle.
 - `Notify.post(...)`:
   Not related. It takes no closure.

 Note: Observers run on the main queue. Beware of deadlocks when posting from a background thread
 that the main thread is synchronously waiting for.
 */

public class Notify {

	/// Observer object type
	public typealias ObservationObject = NSObjectProtocol
	/// Observer ID type
	public typealias ObserverID = UUID

	/// Observer registration (@unchecked Sendable because it is protected by Mutex)
	private struct ObserverEntry: @unchecked Sendable {
		let observer: ObservationObject
		let center: NotificationCenter
		let source: String?
	}

	/// Thread-safe dictionary of observers
	private let state = Mutex([ObserverID : ObserverEntry]())

	/// Number of registered observers
	public var observerCount: Int {
		state.withLock { $0.count }
	}

#if DEBUG
	/// Registration source of each observer (Debug builds only)
	public var observerSources: [ObserverID : String] {
		state.withLock { $0.compactMapValues(\.source) }
	}
#endif

	public init() {}

	deinit {
		removeAllObservers()
	}

	private func register(_ name: Notification.Name,
						  center: NotificationCenter,
						  sender: Any?,
						  source: String?,
						  perform: @escaping @MainActor (_ notification: Notification) -> Void) -> ObserverID {
		let observer = center.addObserver(forName: name, object: sender, queue: .main) { notification in
			// The notification is passed synchronously on the main queue, so it is never shared with other threads
			nonisolated(unsafe) let notification = notification
			MainActor.assumeIsolated { perform(notification) }
		}
		let id = ObserverID()
		state.withLock { observers in
			observers[id] = ObserverEntry(observer: observer, center: center, source: source)
		}

		return id
	}

#if DEBUG
	/// Registers an observer
	@discardableResult
	public func receive(_ name: Notification.Name,
						center: NotificationCenter = .default,
						sender: Any? = nil,
						file: String = #fileID,
						line: Int = #line,
						perform: @escaping @MainActor (_ notification: Notification) -> Void) -> ObserverID {
		register(name, center: center, sender: sender, source: "\(file):\(line)", perform: perform)
	}
	
	/// Registers an observer
	@discardableResult
	public func receive(_ type: any NotificationTypeDeclaration,
						center: NotificationCenter = .default,
						sender: Any? = nil,
						file: String = #fileID,
						line: Int = #line,
						perform: @escaping @MainActor (_ notification: Notification) -> Void) -> ObserverID {
		register(type.name, center: center, sender: sender, source: "\(file):\(line)", perform: perform)
	}
#else
	/// Registers an observer
	@discardableResult
	public func receive(_ name: Notification.Name,
						center: NotificationCenter = .default,
						sender: Any? = nil,
						perform: @escaping @MainActor (_ notification: Notification) -> Void) -> ObserverID {
		register(name, center: center, sender: sender, source: nil, perform: perform)
	}
	
	/// Registers an observer
	@discardableResult
	public func receive(_ type: any NotificationTypeDeclaration,
						center: NotificationCenter = .default,
						sender: Any? = nil,
						perform: @escaping @MainActor (_ notification: Notification) -> Void) -> ObserverID {
		register(type.name, center: center, sender: sender, source: nil, perform: perform)
	}
#endif

	/// Returns whether the observer is registered
	public func isObserverRegistered(id: ObserverID) -> Bool {
		state.withLock { $0[id] != nil }
	}

	/// Removes the observer
	public func removeObserver(with id: ObserverID) {
		let entry = state.withLock { observers in
			observers.removeValue(forKey: id)
		}
		if let entry {
			entry.center.removeObserver(entry.observer)
		}
	}

	/// Removes all observers
	public func removeAllObservers() {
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

public extension Notify {

	/// Posts a notification
	class func post(_ name: Notification.Name,
					center: NotificationCenter = .default,
					sender: Any? = nil,
					userInfo: [AnyHashable : Any]? = nil) {
		center.post(name: name, object: sender, userInfo: userInfo)
	}

	/// Posts a notification
	class func post(_ type: any NotificationTypeDeclaration,
					center: NotificationCenter = .default,
					sender: Any? = nil,
					userInfo: [AnyHashable : Any]? = nil) {
		center.post(name: type.name, object: sender, userInfo: userInfo)
	}

}

public extension Notification {

	/// Returns the value for the key in userInfo
	func userInfoObject<T>(for key: String) -> T? {
		userInfo?[key] as? T
	}

}


// MARK: - NotificationTypeDeclaration

/*
 Usage:
 First, declare your custom notification type names as enum-case.

 ```
 enum AppNotification: String, NotificationTypeDeclaration {
     case objectWillChangeState
     case objectDidChangeState
     case objectCancelled
 }
 ```

 Then you can get a Notification.Name from these enum-cases.
 The default prefix is the type name (module name excluded).

 ```
 AppNotification.objectWillChangeState.name // == Notification.Name("AppNotification.objectWillChangeState")
 AppNotification.objectDidChangeState.name  // == Notification.Name("AppNotification.objectDidChangeState")
 ```


 To customize prefix, implement `prefix()` method which returns any name such as "NS" or an empty string.

 ```
 enum AppNotification: String, NotificationTypeDeclaration {
     static func prefix() -> String {
         "PREFIX"
     }

     case objectWillChangeState
 }

 AppNotification.objectWillChangeState.name // == Notification.Name("PREFIX.objectWillChangeState")
 ```
 */

public protocol NotificationTypeDeclaration: CustomStringConvertible, RawRepresentable where RawValue == String {
	static func prefix() -> String
}

public extension NotificationTypeDeclaration {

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

/*
 Usage:
 The owner is held weakly and passed to the closure as the first argument, so no retain cycle occurs.
 The closure is not called after the owner is released.
 A main actor-isolated class conforms with `@MainActor`.

 ```
 @MainActor
 final class ViewController: NSViewController, @MainActor NotificationObservable {
     let notificationObs = Notify()

     func setup() {
         receive(AppNotification.didChange) { owner, notification in
             owner.reload()
         }
     }
 }
 ```

 The closure is called on the main actor. To run heavy work off the main actor, call a `@concurrent` function from a `Task`.
 `Notification` is not `Sendable`, so extract the values before passing them to the `Task`.

 ```
 receive(AppNotification.didChange) { owner, notification in
     let id: String? = notification.userInfoObject(for: "id")

     Task {
         let result = await Self.process(id) // runs off the main actor
         owner.apply(result)                 // back on the main actor
     }
 }

 @concurrent
 nonisolated static func process(_ id: String?) async -> Result { ... }
 ```

 Note: The `Task` holds the owner strongly, so the owner is not released until the work finishes.
 To stop the work when the owner goes away (e.g. a window is closed), keep the `Task` and cancel it.
 */

public protocol NotificationObservable: AnyObject {
	var notificationObs: Notify { get }
}

public extension NotificationObservable {
	
#if DEBUG
	@MainActor
	@discardableResult
	func receive(_ type: any NotificationTypeDeclaration,
				 center: NotificationCenter = .default,
				 sender: Any? = nil,
				 file: String = #fileID,
				 line: Int = #line,
				 perform: @escaping @MainActor (_ owner: Self, _ notification: Notification) -> Void) -> Notify.ObserverID {
		notificationObs.receive(type.name, center: center, sender: sender, file: file, line: line) { [weak self] notification in
			guard let self else { return }
			perform(self, notification)
		}
	}

	@MainActor
	@discardableResult
	func receive(_ name: Notification.Name,
				 center: NotificationCenter = .default,
				 sender: Any? = nil,
				 file: String = #fileID,
				 line: Int = #line,
				 perform: @escaping @MainActor (_ owner: Self, _ notification: Notification) -> Void) -> Notify.ObserverID {
		notificationObs.receive(name, center: center, sender: sender, file: file, line: line) { [weak self] notification in
			guard let self else { return }
			perform(self, notification)
		}
	}
#else
	@MainActor
	@discardableResult
	func receive(_ type: any NotificationTypeDeclaration,
				 center: NotificationCenter = .default,
				 sender: Any? = nil,
				 perform: @escaping @MainActor (_ owner: Self, _ notification: Notification) -> Void) -> Notify.ObserverID {
		notificationObs.receive(type.name, center: center, sender: sender) { [weak self] notification in
			guard let self else { return }
			perform(self, notification)
		}
	}

	@MainActor
	@discardableResult
	func receive(_ name: Notification.Name,
				 center: NotificationCenter = .default,
				 sender: Any? = nil,
				 perform: @escaping @MainActor (_ owner: Self, _ notification: Notification) -> Void) -> Notify.ObserverID {
		notificationObs.receive(name, center: center, sender: sender) { [weak self] notification in
			guard let self else { return }
			perform(self, notification)
		}
	}
#endif

	func removeObserver(with id: Notify.ObserverID) {
		notificationObs.removeObserver(with: id)
	}
	
	func removeAllObservers() {
		notificationObs.removeAllObservers()
	}
	
}
