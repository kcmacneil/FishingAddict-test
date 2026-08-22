//
//  PostTests.swift
//  FishingAddictTests
//

import XCTest
@testable import FishingAddict

class PostTests: XCTestCase {

	func testInitSetsProperties() {
		let post = Post(imageURL: "https://example.com/image.jpg", imageHeight: 320)

		XCTAssertEqual(post.imageURL, "https://example.com/image.jpg")
		XCTAssertEqual(post.imageHeight, 320)
		XCTAssertNil(post.key)
	}

	func testInitSetsCreationDateToNow() {
		let before = Date()
		let post = Post(imageURL: "https://example.com/image.jpg", imageHeight: 100)
		let after = Date()

		XCTAssertGreaterThanOrEqual(post.creationDate, before)
		XCTAssertLessThanOrEqual(post.creationDate, after)
	}

	func testDictValueContainsExpectedKeysAndValues() {
		let post = Post(imageURL: "https://example.com/image.jpg", imageHeight: 480)
		let dict = post.dictValue

		XCTAssertEqual(dict["image_url"] as? String, "https://example.com/image.jpg")
		XCTAssertEqual(dict["image_height"] as? CGFloat, 480)
		XCTAssertEqual(dict["created_at"] as? TimeInterval,
					   post.creationDate.timeIntervalSince1970)
	}

	func testDictValueHasExactlyThreeEntries() {
		let post = Post(imageURL: "https://example.com/image.jpg", imageHeight: 480)

		XCTAssertEqual(post.dictValue.count, 3)
	}
}
