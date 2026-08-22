//
//  UITableView+ReusableCell.swift
//  FishingAddict
//
//  Copyright © 2018 wirehigh. All rights reserved.
//

import UIKit

protocol ReusableCell {
	static var reuseIdentifier: String { get }
}

extension ReusableCell {
	static var reuseIdentifier: String {
		return String(describing: self)
	}
}

extension UITableView {
	func dequeueReusableCell<Cell: UITableViewCell & ReusableCell>(_ type: Cell.Type) -> Cell {
		guard let cell = dequeueReusableCell(withIdentifier: Cell.reuseIdentifier) as? Cell else {
			fatalError("Couldn't dequeue a cell with identifier \(Cell.reuseIdentifier).")
		}
		return cell
	}
}
