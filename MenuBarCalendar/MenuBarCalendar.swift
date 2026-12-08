//
//  MenuBarCalendarApp.swift
//


import SwiftUI
import EventKit

@main
struct MenuBarCalendarApp: App {
    @NSApplicationDelegateAdaptor(AppDelegate.self) var appDelegate
    @StateObject private var calendarManager = CalendarManager.shared
    @AppStorage("showNextEventInMenuBar") private var showNextEventInMenuBar = true

    var body: some Scene {
        MenuBarExtra {
            ContentView(calendarManager: calendarManager)
        } label: {
            HStack(spacing: 4) {
                if let image = AppDelegate.makeMenuBarImage(for: calendarManager.today) {
                    Image(nsImage: image)
                } else {
                    Image(systemName: "calendar")
                }
                
                if showNextEventInMenuBar, let event = calendarManager.nextEvent {
                    MenuBarEventLabel(event: event)
                }
            }
        }
        .menuBarExtraStyle(.window)
    }
}

/// Compact event label shown in the menu bar next to the calendar icon.
struct MenuBarEventLabel: View {
    let event: EKEvent
    @AppStorage("eventsLabelMaxLength") private var eventsLabelMaxLength = 20

    private var label: String {
        let title = event.title ?? String(localized: "Untitled")
        let shortTitle = title.count > eventsLabelMaxLength
            ? String(title.prefix(eventsLabelMaxLength)) + "…"
            : title
        if event.isAllDay { return shortTitle }
        return " \(Formatters.time.string(from: event.startDate)) \(shortTitle)"
    }

    var body: some View {
        HStack(spacing: 4) {
            Circle()
                .fill(Color(cgColor: event.calendar.cgColor))
                .frame(width: 6, height: 6)

            Text(label)
                .font(.system(size: 10, weight: .regular))
                .lineLimit(1)
                .truncationMode(.tail)
                .frame(maxWidth: 100)
        }
    }
}
