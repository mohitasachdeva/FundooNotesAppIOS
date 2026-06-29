import SwiftUI
import SwiftData

@main

struct FundooNotesApp: App {

    init() {
        NotificationManager.shared.requestPermission()
    }

    var body: some Scene {
        WindowGroup {
            HomeView()
        }
        .modelContainer(for: Note.self)
    }
}
