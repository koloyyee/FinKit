//
//  NumeralNounTest.swift
//  FinKitTests
//
//  Created by Loy Yee Ko on 2026-02-22.
//

import Testing
@testable import FinKit


struct NumeralNounTest {

    @Test func th() {
        let t = NumeralNoun(noun: "t")
        #expect(t != nil)
        #expect(t!.description == "thousand")
        #expect(t!.rawValue == 1_000)
    }

    @Test func thPrefix() {
        let t = NumeralNoun(noun: "th")
        #expect(t != nil)
        #expect(t!.description == "thousand")
        #expect(t!.rawValue == 1_000)
    }

    @Test func m() {
        let m = NumeralNoun(noun: "m")
        #expect(m != nil)
        #expect(m!.description == "million")
        #expect(m!.rawValue == 1_000_000)
    }

    @Test func b() {
        let b = NumeralNoun(noun: "b")
        #expect(b != nil)
        #expect(b!.description == "billion")
        #expect(b!.rawValue == 1_000_000_000)
    }

    @Test func tr() {
        let tr = NumeralNoun(noun: "tr")
        #expect(tr != nil)
        #expect(tr!.description == "trillion")
        #expect(tr!.rawValue == 1_000_000_000_000)
    }

    @Test func longPrefixes() {
        let th = NumeralNoun(noun: "thousand")
        let m = NumeralNoun(noun: "million")
        let b = NumeralNoun(noun: "billion")
        let tr = NumeralNoun(noun: "trillion")
        #expect(th?.description == "thousand")
        #expect(m?.description == "million")
        #expect(b?.description == "billion")
        #expect(tr?.description == "trillion")
    }

    @Test func caseInsensitive() {
        let m = NumeralNoun(noun: "M")
        let b = NumeralNoun(noun: "Bi")
        let tr = NumeralNoun(noun: "TR")
        #expect(m?.description == "million")
        #expect(b?.description == "billion")
        #expect(tr?.description == "trillion")
    }

    @Test func invalid() {
        let invalid = NumeralNoun(noun: "x")
        #expect(invalid == nil)
    }
}
