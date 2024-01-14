//
//  Once.swift
//
//  Created by usagimaru on 2023/01/06.
//

import Foundation

public typealias OnceFunction = (() -> Void)
public func executeOnce(_ execute: () -> Void) -> OnceFunction? {
	execute()
	return { return nil }()
}

/*
 // Define your setup code like this:
 
 lazy var setup: OnceFunction = { [self] in
	// something
 }
 
 ---
 
 // And call it:
 
 setup()
 */
