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
	
	static func show(forUID uid: String, completion: @escaping (ServiceResult<User?>) -> Void) {
		let ref = Database.database().reference().child("users").child(uid)
		ref.observeSingleEvent(of: .value, with: { (snapshot) in
			guard snapshot.exists() else {
				return completion(.success(nil))
			}
			guard let user = User(snapshot: snapshot) else {
				return completion(.failure(FishingAddictError.invalidResponse("user")))
			}
			
			completion(.success(user))
		}, withCancel: { error in
			completion(.failure(error))
		})
	}
	
	
	static func create(_ firUser: FIRUser, username: String, completion: @escaping (ServiceResult<User>) -> Void) {
		let userAttrs = ["username": username]
		
		let ref = Database.database().reference().child("users").child(firUser.uid)
		ref.setValue(userAttrs) { (error, ref) in
			if let error = error {
				return completion(.failure(error))
			}
			
			ref.observeSingleEvent(of: .value, with: { (snapshot) in
				guard let user = User(snapshot: snapshot) else {
					return completion(.failure(FishingAddictError.invalidResponse("user")))
				}
				completion(.success(user))
			}, withCancel: { error in
				completion(.failure(error))
			})
		}
	}
	static func posts(for user: User, completion: @escaping (ServiceResult<[Post]>) -> Void) {
		let ref = Database.database().reference().child("posts").child(user.uid)
		
		ref.observeSingleEvent(of: .value, with: { (snapshot) in
			guard let snapshots = snapshot.children.allObjects as? [DataSnapshot] else {
				return completion(.failure(FishingAddictError.invalidResponse("post")))
			}
			
			var posts = [Post]()
			for snapshot in snapshots.reversed() {
				guard let post = Post(snapshot: snapshot) else {
					return completion(.failure(FishingAddictError.invalidResponse("post")))
				}
				posts.append(post)
			}
			completion(.success(posts))
		}, withCancel: { error in
			completion(.failure(error))
		})
	}

}
