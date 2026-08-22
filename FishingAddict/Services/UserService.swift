//
//   UserService.swift
//  FishingAddict
//
//  Created by Kevin MacNeil on 12/2/18.
//  Copyright © 2018 wirehigh. All rights reserved.
//

import FirebaseAuth.FIRUser
import FirebaseDatabase

struct UserService {
	
	static func show(forUID uid: String, completion: @escaping (User?) -> Void) {
		let ref = DatabaseReference.user(uid: uid)
		ref.observeSingleEvent(of: .value, with: { (snapshot) in
			guard let user = User(snapshot: snapshot) else {
				return completion(nil)
			}
			
			completion(user)
		})
	}
	
	
	static func create(_ firUser: FIRUser, username: String, completion: @escaping (User?) -> Void) {
		let userAttrs = [Constants.Database.username: username]
		
		let ref = DatabaseReference.user(uid: firUser.uid)
		ref.setValue(userAttrs) { (error, ref) in
			if ServiceError.handle(error, completion: completion) { return }
			
			ref.observeSingleEvent(of: .value, with: { (snapshot) in
				let user = User(snapshot: snapshot)
				completion(user)
			})
		}
	}
	static func posts(for user: User, completion: @escaping ([Post]) -> Void) {
		let ref = DatabaseReference.posts(uid: user.uid)
		
		ref.observeSingleEvent(of: .value, with: { (snapshot) in
			guard let snapshot = snapshot.children.allObjects as? [DataSnapshot] else {
				return completion([])
			}
			
			let posts = snapshot.reversed().compactMap(Post.init)
			completion(posts)
		})
	}

}
