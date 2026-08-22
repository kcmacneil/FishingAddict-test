//
//  UIImageSizeTests.swift
//  FishingAddictTests
//

import XCTest
@testable import FishingAddict

class UIImageSizeTests: XCTestCase {

	private func makeImage(width: CGFloat, height: CGFloat) -> UIImage {
		UIGraphicsBeginImageContextWithOptions(CGSize(width: width, height: height), true, 1)
		defer { UIGraphicsEndImageContext() }
		return UIGraphicsGetImageFromCurrentImageContext()!
	}

	func testAspectHeightForTallImageIsCappedAtScreenHeight() {
		// height ratio (1472/736 = 2) dominates width ratio (414/414 = 1)
		let image = makeImage(width: 414, height: 1472)

		XCTAssertEqual(image.aspectHeight, 736, accuracy: 0.001)
	}

	func testAspectHeightForWideImageScalesByWidthRatio() {
		// width ratio (828/414 = 2) dominates height ratio (736/736 = 1)
		let image = makeImage(width: 828, height: 736)

		XCTAssertEqual(image.aspectHeight, 368, accuracy: 0.001)
	}

	func testAspectHeightForExactFitImageIsUnchanged() {
		let image = makeImage(width: 414, height: 736)

		XCTAssertEqual(image.aspectHeight, 736, accuracy: 0.001)
	}

	func testAspectHeightForSquareImageMatchingWidth() {
		// width ratio (414/414 = 1) dominates height ratio (414/736)
		let image = makeImage(width: 414, height: 414)

		XCTAssertEqual(image.aspectHeight, 414, accuracy: 0.001)
	}
}
