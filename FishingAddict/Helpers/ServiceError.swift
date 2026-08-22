//
//  ServiceError.swift
//  FishingAddict
//
//  Copyright © 2018 wirehigh. All rights reserved.
//

import Foundation

struct ServiceError {
	/// Reports a backend failure and forwards `nil` to `completion`.
	/// Returns `true` when an error was present, so callers can bail out.
	@discardableResult
	static func handle<Value>(_ error: Error?, completion: (Value?) -> Void) -> Bool {
		guard let error = error else { return false }
		
		assertionFailure(error.localizedDescription)
		completion(nil)
		return true
	}
}
