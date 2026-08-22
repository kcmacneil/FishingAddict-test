//
//  Constants.swift
//  FishingAddict
//
//  Created by Kevin MacNeil on 12/2/18.
//  Copyright © 2018 wirehigh. All rights reserved.
//

import Foundation

enum ServiceResult<Value> {
	case success(Value)
	case failure(Error)
}

enum FishingAddictError: LocalizedError {
	case authenticationUnavailable
	case imageEncodingFailed
	case invalidResponse(String)

	var errorDescription: String? {
		switch self {
		case .authenticationUnavailable:
			return "Authentication is currently unavailable."
		case .imageEncodingFailed:
			return "The selected image could not be prepared for upload."
		case .invalidResponse(let resource):
			return "The \(resource) data received from the server was invalid."
		}
	}
}

struct Constants {
	struct Segue {
		static let toCreateUsername = "toCreateUsername"
	}
	struct UserDefaults {
		static let currentUser = "currentUser"
	}
}
