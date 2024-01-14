//
//  ScheduledTimerController.swift
//
//  Created by usagimaru on 2023/12/09.
//  Copyright © 2023 usagimaru.
//

import Foundation

protocol ScheduledTimerControllerProtocol: AnyObject {
	
	var timeInterval: TimeInterval {get}
	var repeats: Bool {get}
	
	// Should define as a weak property in a class
	var timeUpdater: Timer? {get set}
	
	func timerHandler(_ timer: Timer)
	
}

extension ScheduledTimerControllerProtocol {
	
	@discardableResult
	func stopScheduledTimer() -> Self {
		timeUpdater?.invalidate()
		timeUpdater = nil
		
		return self
	}
	
	@discardableResult
	func startScheduledTimer(_ customTimeInterval: TimeInterval? = nil,
							 repeats: Bool? = nil,
							 runLoopMode: RunLoop.Mode = .common) -> Self
	{
		let interval = customTimeInterval ?? timeInterval
		let repeats = repeats ?? self.repeats
		
		stopScheduledTimer()
		let timeUpdater = Timer.scheduledTimer(withTimeInterval: interval, repeats: repeats, block: { [weak self] timer in
			self?.timerHandler(timer)
		})
		
		self.timeUpdater = timeUpdater
		RunLoop.current.add(timeUpdater, forMode: runLoopMode)
		
		return self
	}
	
}

class ScheduledTimerController: ScheduledTimerControllerProtocol {
	
	var timeInterval: TimeInterval {
		1
	}
	var repeats: Bool {
		true
	}
	weak var timeUpdater: Timer?
	private var _timerHandler: ((Timer) -> Void)?
	
	init(_ timerHandler: @escaping (Timer) -> Void) {
		self._timerHandler = timerHandler
	}
	
	func timerHandler(_ timer: Timer) {
		_timerHandler?(timer)
	}
	
}

/*
 // To initialize and start timer.
 
 let timerController = ScheduledTimerController({ timer in
	// handle timer event
 }).startScheduledTimer()
 
 
 // To stop timer.
 
 timerController.stopScheduledTimer()
 
 */
