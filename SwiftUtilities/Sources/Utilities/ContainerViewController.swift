//
//  ContainerViewController.swift
//
//  Created by usagimaru on 2023/12/10.
//  Copyright © 2023 usagimaru.
//

import Cocoa

class ContainerViewController: NSViewController {
	
	private(set) var embeddedViewControllers = [NSViewController]()
	
	override func prepare(for segue: NSStoryboardSegue, sender: Any?) {
		if case let vc as NSViewController = segue.destinationController  {
			embeddedViewControllers.append(vc)
		}
	}
	
}
