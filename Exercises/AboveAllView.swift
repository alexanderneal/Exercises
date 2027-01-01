//
//  AboveAllView.swift
//  Exercises
//
//  Created by Alexander Neal on 4/8/25.
//

import SwiftUI

struct AboveAllView: View {
    /// The app version for which the user last saw the What's New page.
    @AppStorage("lastSeenWhatsNewVersion") private var lastSeenWhatsNewVersion: String = ""
    @State private var showingWhatsNew: Bool = false

    private var currentVersion: String {
        Bundle.main.object(forInfoDictionaryKey: "CFBundleShortVersionString") as? String ?? "1.0"
    }

    var body: some View {
        TabView {
            ContentView()
                .tabItem {
                    Image(systemName: "dumbbell")
                    Text("Weights")
                }
            PilatesListView()
                .tabItem{
                    Image(systemName: "figure.cooldown")
                    Text("Pilates")
                }
        }
        // Show What's New once per app version.
        .onAppear {
            if lastSeenWhatsNewVersion != currentVersion {
                showingWhatsNew = true
            }
        }
        .sheet(isPresented: $showingWhatsNew, onDismiss: {
            lastSeenWhatsNewVersion = currentVersion
        }) {
            WhatsNewView()
        }

    }
}

#Preview {
    AboveAllView()
}
