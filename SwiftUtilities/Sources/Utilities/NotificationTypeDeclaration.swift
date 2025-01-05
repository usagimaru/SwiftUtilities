//
//  NotificationTypeDeclaration.swift
//
//  Created by usagimaru on 2024/12/30.
//

import Foundation

/*
 Usage:
 First, declare your custom notification type names as enum-case. (e.g. enum is named `NotificationType` and any case declarations)
 Then set any prefix string for rawValue on `prefix` if needed.
 
 ```
 enum NotificationType: String, NotificationTypeDeclaration {
	static func prefix() -> String {
		"PREFIX" // return any name such as "NS", or empty string.
	}
 
	case objectWillChangeState
	case objectDidChangeState
	case objectCancelled
 }
 ```
 
 You can get a Notification.Name from these enum-cases.
 
 ```
 NotificationType.objectWillChangeState.name // == Notification.Name("objectWillChangeState")
 NotificationType.objectDidChangeState.name  // == Notification.Name("objectDidChangeState")
 ```
 */

protocol NotificationTypeDeclaration: CustomStringConvertible, RawRepresentable where RawValue == String {
	static func prefix() -> String
}

extension NotificationTypeDeclaration {
	var name: Notification.Name {
		let prefix = Self.prefix()
		let dot = prefix.isEmpty ? "" : "."
		return Notification.Name("\(prefix)\(dot)\(Self.self).\(self.rawValue)")
	}
	
	var description: String {
		name.rawValue
	}
}
