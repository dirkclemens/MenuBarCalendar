import AboutKit
import Foundation

extension AboutConfiguration {
    /// Contents of the “About MenuBarCalendar” window (AboutKit).
    static let app = AboutConfiguration(
        tagline: String(localized: "Month grid, upcoming events and reminders – one click away in the menu bar."),
        links: [
            .sourceCode(URL(string: "https://github.com/dirkclemens/MenuBarCalendar")!),
            .website(URL(string: "https://www.adcore.de/public/MenuBarCalendar/landing.html")!),
            .feedback(URL(string: "https://github.com/dirkclemens/MenuBarCalendar/issues")!)
        ],
        license: "PolyForm Noncommercial 1.0.0",
        publisher: "adcore.de",
        copyright: "© 2026 Dirk Clemens"
    )
}
