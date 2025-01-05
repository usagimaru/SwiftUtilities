//
//  NotificationTypeDeclaration.swift
//
//  Created by usagimaru on 2024/12/30.
//

import Foundation

/*
 Usage:
 First, declare your custom notification type names as enum-case. (e.g. enum is named `NotificationType` and any case declarations)
 
 ```
 enum NotificationType: String, NotificationTypeDeclaration {
	case objectWillChangeState
	case objectDidChangeState
	case objectCancelled
 }
 ```
 
 
 To declare prefix, implement `prefix()` method which returns any name such as “NS” or an empty string.
 The default implementation returns a string like “MODULENAME.TYPENAME”.
 ```
 enum NotificationType: String, NotificationTypeDeclaration {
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
 NotificationType.objectWillChangeState.name // == Notification.Name("objectWillChangeState")
 NotificationType.objectDidChangeState.name  // == Notification.Name("objectDidChangeState")
 ```
 */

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
}
