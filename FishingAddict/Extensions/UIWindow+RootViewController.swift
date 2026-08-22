//
//  UIWindow+RootViewController.swift
//  FishingAddict
//
//  Copyright © 2018 wirehigh. All rights reserved.
//

import UIKit

extension UIWindow {
	func setRootViewController(_ viewController: UIViewController) {
		rootViewController = viewController
		makeKeyAndVisible()
	}
	
	func setRootViewController(for storyboardType: UIStoryboard.FAType) {
		setRootViewController(UIStoryboard.initialViewController(for: storyboardType))
	}
}
