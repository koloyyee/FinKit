//
//  FinKitTests.swift
//  FinKitTests
//
//  Created by Loy Yee Ko on 2026-02-22.
//

import Testing
@testable import FinKit

struct FinKitTests {

    @Test func thToM() async throws {
        let inputs = [
            "123.45t to m",
			"123.45th to m",
			"123.45 tho to m",
			"123.45 thou to m",
			"123.45 thous to m",
			"123.45 thousan to m",
			"123.45 thousand to m",
			
			"123.45t to m",
			"123.45th to mi",
			"123.45 tho to mil",
			"123.45 thou to mill",
			"123.45 thous to milli",
			"123.45 thousan to millio",
			"123.45 thousand to million",

		]
		let expected = "0.12345 million"
		for input in inputs {
			let parsed = parse(input: input)
			#expect(parsed == expected)
        }
    }

    @Test func mToB() async throws {
        let inputs = [
            "123.45m to b",
            "123.45mi to b",
            "123.45 mil to b",
            "123.45 mill to b",
            "123.45 milli to b",
            "123.45 millio to b",
            "123.45 million to b",

            "123.45m to b",
            "123.45mi to bi",
            "123.45 mil to bil",
            "123.45 mill to bill",
            "123.45 milli to billi",
            "123.45 millio to billio",
            "123.45 million to billion",
        ]
        let expected = "0.12345 billion"
        for input in inputs {
            let parsed = parse(input: input)
            #expect(parsed == expected)
        }
    }

    @Test func bToTr() async throws {
        let inputs = [
            "123.45b to tr",
            "123.45bi to tr",
            "123.45 bil to tr",
            "123.45 bill to tr",
            "123.45 billi to tr",
            "123.45 billio to tr",
            "123.45 billion to tr",

            "123.45b to tr",
            "123.45bi to tri",
            "123.45 bil to tril",
            "123.45 bill to trill",
            "123.45 billi to trilli",
            "123.45 billio to trillio",
            "123.45 billion to trillion",
        ]
        let expected = "0.12345 trillion"
        for input in inputs {
            let parsed = parse(input: input)
            #expect(parsed == expected)
        }
    }

    @Test func mToTh() async throws {
        let inputs = [
            "123.45m to t",
            "123.45mi to t",
            "123.45 mil to t",
            "123.45 mill to t",
            "123.45 milli to t",
            "123.45 millio to t",
            "123.45 million to t",

            "123.45m to t",
            "123.45mi to th",
            "123.45 mil to tho",
            "123.45 mill to thou",
            "123.45 milli to thous",
            "123.45 millio to thousan",
            "123.45 million to thousand",
        ]
        let expected = "123450.0 thousand"
        for input in inputs {
            let parsed = parse(input: input)
            #expect(parsed == expected)
        }
    }

    @Test func trToB() async throws {
        let inputs = [
            "123.45tr to b",
            "123.45tri to b",
            "123.45 tril to b",
            "123.45 trill to b",
            "123.45 trilli to b",
            "123.45 trillio to b",
            "123.45 trillion to b",

            "123.45tr to b",
            "123.45tri to bi",
            "123.45 tril to bil",
            "123.45 trill to bill",
            "123.45 trilli to billi",
            "123.45 trillio to billio",
            "123.45 trillion to billion",
        ]
        let expected = "123450.0 billion"
        for input in inputs {
            let parsed = parse(input: input)
            #expect(parsed == expected)
        }
    }

}
