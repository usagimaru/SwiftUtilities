//
//  ScheduledTimerController.swift
//
//  Created by usagimaru on 2023/12/09.
//  Copyright © 2023 usagimaru.
//

import Foundation

/* Usage:
 
 let timerController = ScheduledTimerController { controller in
	// handle timer event
 }.start(timeInterval: 1.0, repeats: true)
 
 timerController.stop()
 */


class ScheduledTimerController {

	private(set) var isRepeated: Bool = false
	private(set) weak var timer: Timer?
	var timerHandler: ((ScheduledTimerController) -> Void)

	init(timerHandler: @escaping (ScheduledTimerController) -> Void) {
		self.timerHandler = timerHandler
	}

	@discardableResult
	func stop() -> Self {
		timer?.invalidate()
		timer = nil
		isRepeated = false
		return self
	}

	@discardableResult
	func start(timeInterval: TimeInterval,
			   repeats: Bool,
			   fireImmediately: Bool = false,
			   runLoopMode: RunLoop.Mode = .common) -> Self
	{
		stop()
		self.isRepeated = repeats

		let timer = Timer(timeInterval: timeInterval, repeats: repeats, block: { [weak self] timer in
			if let self {
				self.timerHandler(self)
			}
		})

		self.timer = timer
		RunLoop.current.add(timer, forMode: runLoopMode)

		if fireImmediately {
			timerHandler(self)
		}

		return self
	}

}
