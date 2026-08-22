//
//  CreateUsernameViewController.swift
//  FishingAddict
//
//  Created by Kevin MacNeil on 12/2/18.
//  Copyright © 2018 wirehigh. All rights reserved.
//

import UIKit
import FirebaseAuth
import FirebaseDatabase

class CreateUsernameViewController: UIViewController {
    @IBOutlet weak var nextButton: UIButton!
    @IBOutlet weak var usernameTextField: UITextField!
    
    override func viewDidLoad(){
		super.viewDidLoad()
	}
    
	@IBAction func nextButtonTapped(_ sender: UIButton) {
		guard let firUser = Auth.auth().currentUser,
			let input = usernameTextField.text else { return }
		
		let username = input.trimmingCharacters(in: .whitespacesAndNewlines)
		guard isValidUsername(username) else {
			presentInvalidUsernameAlert()
			return
		}
		
		UserService.create(firUser, username: username) { (user) in
			guard let user = user else {
				// handle error
				return
			}
			//set userdefaults for persistance
			User.setCurrent(user, writeToUserDefaults: true)
			//redirect to main.storyboard
			let initialViewController = UIStoryboard.initialViewController(for: .main)
			self.view.window?.rootViewController = initialViewController
			self.view.window?.makeKeyAndVisible()
		}
	}
	
	// Usernames must be 3-20 characters: letters, numbers, or underscores.
	private func isValidUsername(_ username: String) -> Bool {
		let pattern = "^[A-Za-z0-9_]{3,20}$"
		return username.range(of: pattern, options: .regularExpression) != nil
	}
	
	private func presentInvalidUsernameAlert() {
		let alert = UIAlertController(title: "Invalid Username",
									  message: "Usernames must be 3-20 characters and contain only letters, numbers, or underscores.",
									  preferredStyle: .alert)
		alert.addAction(UIAlertAction(title: "OK", style: .default))
		present(alert, animated: true)
	}
}
