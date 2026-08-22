//
//  UserTests.swift
//  FishingAddictTests
//

import XCTest
@testable import FishingAddict

class UserTests: XCTestCase {

	override func tearDown() {
		UserDefaults.standard.removeObject(forKey: Constants.UserDefaults.currentUser)
		super.tearDown()
	}

	func testInitSetsProperties() {
		let user = User(uid: "abc123", username: "angler")

		XCTAssertEqual(user.uid, "abc123")
		XCTAssertEqual(user.username, "angler")
	}

	func testSetCurrentUpdatesCurrentUser() {
		let user = User(uid: "uid-1", username: "fisher")

		User.setCurrent(user)

		XCTAssertEqual(User.current.uid, "uid-1")
		XCTAssertEqual(User.current.username, "fisher")
	}

	func testSetCurrentWithoutWriteDoesNotTouchUserDefaults() {
		UserDefaults.standard.removeObject(forKey: Constants.UserDefaults.currentUser)
		let user = User(uid: "uid-2", username: "caster")

		User.setCurrent(user)

		XCTAssertNil(UserDefaults.standard.data(forKey: Constants.UserDefaults.currentUser))
	}

	func testSetCurrentWithWriteStoresEncodedUserInUserDefaults() throws {
		let user = User(uid: "uid-3", username: "troller")

		User.setCurrent(user, writeToUserDefaults: true)

		let data = try XCTUnwrap(UserDefaults.standard.data(forKey: Constants.UserDefaults.currentUser))
		let decoded = try JSONDecoder().decode(User.self, from: data)
		XCTAssertEqual(decoded.uid, "uid-3")
		XCTAssertEqual(decoded.username, "troller")
	}

	func testUserCodableRoundTrip() throws {
		let user = User(uid: "uid-4", username: "netter")

		let data = try JSONEncoder().encode(user)
		let decoded = try JSONDecoder().decode(User.self, from: data)

		XCTAssertEqual(decoded.uid, user.uid)
		XCTAssertEqual(decoded.username, user.username)
	}
}
