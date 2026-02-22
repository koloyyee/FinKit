//
//  Utils.swift
//  FinKit
//
//  Created by Loy Yee Ko on 2026-02-22.
//

import Foundation
import SwiftUI
import Playgrounds

func copy(_ output: String) {
	let pasteboard = NSPasteboard.general
	pasteboard.clearContents()
	guard let match = output.firstMatch(of: /(\d+(?:\.\d+))/) else { return }
	pasteboard.setString(String(match.1), forType: .string)
}

func parse(input: String) -> String {
	let valueGrouper = /(\d+(?:\.\d+)?)(?:\s*)(\w+)\s+(\w+)\s+(\w+)/
	
	if let match = input.firstMatch(of: valueGrouper) {
		guard let fromAmount = Double(match.1) else { return "" }
		guard let fromNumeral = NumeralNoun(noun: String(match.2)) else { return "" }
		let _ = match.3
		guard let toNumeral = NumeralNoun(noun: String(match.4)) else { return "" }
		let result = (fromAmount * fromNumeral.rawValue) / toNumeral.rawValue
		
		return "\(result) \(toNumeral.description)"
	}
	return ""
}

#Playground {
	let inputs = [
		"2356.85 t to b",
		"2356.85 th to bi",
		"2356.85 tho to bil",
		"2356.85 tho to bil",
		
		"2356.85t to bill",
		"2356.85 tr to bill",
		"2356.85 tr to B",
	]
	for input in inputs {
		let output = parse(input: input)
		if let match = output.firstMatch(of: /(\d+(?:\.\d+))/) {
			match.1
		}
	}
	parse(input: "123.45 t to m")
}
