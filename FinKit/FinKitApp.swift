//
//  FinKitApp.swift
//  FinKit
//
//  Created by Loy Yee Ko on 2026-02-22.
//

import SwiftUI

@main
struct FinKitApp: App {
    var body: some Scene {
//        WindowGroup {
//            ContentView()
//        }
		MenuBarExtra("Utility App", systemImage: "hammer") {
			MainView()
				.padding()
		}
		.menuBarExtraStyle(.window)
    }
}
