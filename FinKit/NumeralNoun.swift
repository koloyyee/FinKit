//
//  NumeralNoun.swift
//  FinKit
//
//  Created by Loy Yee Ko on 2026-02-22.
//

import Foundation

enum NumeralNoun: Double {
    case th = 1_000
    case m = 1_000_000
    case b = 1_000_000_000
    case tr = 1_000_000_000_000

    init?(noun: String) {
        let prefix = noun.prefix(2).lowercased()
        switch prefix {
            case _ where prefix == "t" || prefix == "th": self = .th
            case "tr": self = .tr
            case _ where prefix.starts(with: "m"): self = .m
            case _ where prefix.starts(with: "b"): self = .b
            default: return nil
        }
    }

    var description: String {
        switch self {
            case .th: "thousand"
            case .b: "billion"
            case .m: "million"
            case .tr: "trillion"
        }
    }
}
