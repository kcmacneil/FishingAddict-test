//
//  StoryboardUtilityTests.swift
//  FishingAddictTests
//

import XCTest
@testable import FishingAddict

class StoryboardUtilityTests: XCTestCase {

	func testFATypeFilenameIsCapitalizedRawValue() {
		XCTAssertEqual(UIStoryboard.FAType.main.filename, "Main")
		XCTAssertEqual(UIStoryboard.FAType.login.filename, "Login")
	}

	func testFATypeRawValues() {
		XCTAssertEqual(UIStoryboard.FAType.main.rawValue, "main")
		XCTAssertEqual(UIStoryboard.FAType.login.rawValue, "login")
	}
}
