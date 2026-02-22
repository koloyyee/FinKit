//
//  ContentView.swift
//  FinKit
//
//  Created by Loy Yee Ko on 2026-02-22.
//

// MARK: goal - parse input from thousands <-> millions <-> billions <-> thousands

/// Project overview:
///
/// Digit Scaler is a macOS Menu Bar Extra application helps me to quickly scale from thousands to millions or billions vice versa
/// Supports input parsing with case insensitive:
/// "100th to m" (thousands to millions),
/// "100t to m" (thousands to millions),
/// "100thou to mill" (thousands to millions),
/// "100tr to m" (trillions to millions),
///
/// Lookup KV:
///  t(housands): thousands
///  m(illions): millions
///  b(illions): billions
///  tr(illions): trillions
///
/// Syntax:
///  "<From amount> <Numeral Noun> to <Numeral Noun> "

import SwiftUI

struct MainView: View {

	var body: some View {
		DigitScaler()
			.padding()
	}

}

struct DigitScaler: View {

	@State private var input = ""
	@State private var output = ""
	@State private var hasCopied = false

	var body: some View {
		Section {
			Label("Input amount:", systemImage: "guidepoint.vertical.numbers")
			TextField("e.g: 234.45 b to m", text: $input)
				.onChange(of: input) { _, newValue in
					output = parse(input: newValue)
				}
		}

		if !output.isEmpty {
			HStack {
				Text(output)
				Button {
					withAnimation {
						copy(output)
						hasCopied = true
						Task {
							try? await Task.sleep(for: .seconds(3))
							hasCopied = false
						}
					}

				} label: {
					Label("clipboard", systemImage: hasCopied ? "checkmark" : "document.on.clipboard")
						.frame(width: 20, height: 20)
						.labelStyle(.iconOnly)
						.foregroundStyle(hasCopied ? .green : .primary)
						.animation(.easeInOut, value: hasCopied)
				}
			}
		}
	}
}

#Preview {
	MainView()
}
