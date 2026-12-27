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


@MainActor
public class ScheduledTimerController {

	public private(set) var isRepeated: Bool = false
	public private(set) weak var timer: Timer?
	public var timerHandler: ((ScheduledTimerController) -> Void)

	public init(timerHandler: @escaping (ScheduledTimerController) -> Void) {
		self.timerHandler = timerHandler
	}

	@discardableResult
	public func stop() -> Self {
		timer?.invalidate()
		timer = nil
		isRepeated = false
		return self
	}

	@discardableResult
	public func start(timeInterval: TimeInterval,
			   repeats: Bool,
			   fireImmediately: Bool = false,
			   runLoopMode: RunLoop.Mode = .common) -> Self
	{
		stop()
		self.isRepeated = repeats

		let timer = Timer(timeInterval: timeInterval, repeats: repeats, block: { [weak self] timer in
			MainActor.assumeIsolated {
				if let self {
					self.timerHandler(self)
				}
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
