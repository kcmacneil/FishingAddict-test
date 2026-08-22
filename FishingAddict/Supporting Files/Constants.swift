//
//  Constants.swift
//  FishingAddict
//
//  Created by Kevin MacNeil on 12/2/18.
//  Copyright © 2018 wirehigh. All rights reserved.
//

import Foundation

struct Constants {
	struct Segue {
		static let toCreateUsername = "toCreateUsername"
	}
	struct UserDefaults {
		static let currentUser = "currentUser"
	}
	struct Database {
		static let users = "users"
		static let posts = "posts"
		static let username = "username"
		static let imageURL = "image_url"
		static let imageHeight = "image_height"
		static let createdAt = "created_at"
	}
}
