//
//  ConstantsTests.swift
//  FishingAddictTests
//

import XCTest
@testable import FishingAddict

class ConstantsTests: XCTestCase {

	func testSegueConstants() {
		XCTAssertEqual(Constants.Segue.toCreateUsername, "toCreateUsername")
	}

	func testUserDefaultsConstants() {
		XCTAssertEqual(Constants.UserDefaults.currentUser, "currentUser")
	}
}
