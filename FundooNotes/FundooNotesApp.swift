import SwiftUI
import SwiftData

@main
struct FundooNotesApp: App {

    @AppStorage("isDarkMode") private var isDarkMode = false

    var body: some Scene {
        WindowGroup {
            HomeView()
                .preferredColorScheme(isDarkMode ? .dark : .light)
        }
        .modelContainer(for: Note.self)
    }
}
