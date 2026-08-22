//
//  LoginViewController.swift
//  FishingAddict
//
//  Created by Kevin MacNeil on 12/2/18.
//  Copyright © 2018 wirehigh. All rights reserved.
//
typealias FIRUser = FirebaseAuth.User

import UIKit
import FirebaseAuth
import FirebaseUI
import FirebaseDatabase


class LoginViewController: UIViewController {
	
    @IBOutlet weak var loginButton: UIButton!
    
    override func viewDidLoad() {
		super.viewDidLoad()

		// Do any additional setup after loading the view, typically from a nib.
	}
	
	override func didReceiveMemoryWarning() {
		super.didReceiveMemoryWarning()
		//Dispose of resources that can be recreated
		
	}
    @IBAction func loginButtonTapped(_ sender: UIButton) {
        print("login Button Tapped")
        guard let authUI = FUIAuth.defaultAuthUI() else {
			presentError(FishingAddictError.authenticationUnavailable)
			return
		}
        authUI.delegate = self
        let providers: [FUIAuthProvider] = [FUIGoogleAuth()]
        authUI.providers = providers
        let authViewController = authUI.authViewController()
        present(authViewController, animated: true)
    }
}
//MARK: -Extensions
extension LoginViewController: FUIAuthDelegate {
    func authUI(_ authUI: FUIAuth, didSignInWith authDataResult: AuthDataResult?, error: Error?) {
        if let error = error{
            presentError(error)
            return
        }
		guard let user = authDataResult?.user else {
			presentError(FishingAddictError.invalidResponse("authentication"))
			return
		}

		UserService.show(forUID: user.uid) { result in
			switch result {
			case .success(let user):
				if let user = user {
					do {
						try User.setCurrent(user, writeToUserDefaults: true)
						let initialViewController = UIStoryboard.initialViewController(for: .main)
						self.view.window?.rootViewController = initialViewController
						self.view.window?.makeKeyAndVisible()
					} catch {
						self.presentError(error)
					}
				} else {
					self.performSegue(withIdentifier: Constants.Segue.toCreateUsername, sender: self)
				}
			case .failure(let error):
				self.presentError(error)
			}
		}
		
		print("handle user signup / login)")
    }
}
