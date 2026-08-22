//
//  DatabaseReference+Utility.swift
//  FishingAddict
//
//  Copyright © 2018 wirehigh. All rights reserved.
//

import FirebaseDatabase

extension DatabaseReference {
	static var root: DatabaseReference {
		return Database.database().reference()
	}
	
	static func user(uid: String) -> DatabaseReference {
		return root.child(Constants.Database.users).child(uid)
	}
	
	static func posts(uid: String) -> DatabaseReference {
		return root.child(Constants.Database.posts).child(uid)
	}
}
