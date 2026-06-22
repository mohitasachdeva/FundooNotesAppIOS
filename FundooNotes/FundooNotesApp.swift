//
//  FundooNotesApp.swift
//  FundooNotes
//
//  Created by mohita khurana on 22/06/26.
//

import SwiftUI

@main
struct FundooNotesApp: App {
    var body: some Scene {
        WindowGroup {
            HomeView()
                .modelContainer(for: Note.self)
        }
    }
}
