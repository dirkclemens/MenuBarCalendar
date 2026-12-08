//
//  SettingsView.swift
//


import SwiftUI
import UpdateKit
import EventKit

struct SettingsView: View {
    @ObservedObject var calendarManager: CalendarManager
    @ObservedObject private var updateChecker = UpdateChecker.shared
    @AppStorage("showNextEventInMenuBar") private var showNextEventInMenuBar = true
    @AppStorage("eventsListDaysRange") private var eventsListDaysRange = 7
    @AppStorage("eventsLabelMaxLength") private var eventsLabelMaxLength = 20
    @AppStorage("showReminders") private var showReminders = true
    @AppStorage("showDockIcon") private var showDockIcon = false
    @AppStorage("showAllDayEventsInMenuBar") private var showAllDayEventsInMenuBar = false
    @State private var launchAtLogin = AppDelegate.instance?.isLaunchOnLoginEnabled() ?? false

    var body: some View {
        Form {
            Section("Calendars") {
                VStack {
                    CalendarsListView(calendarManager: calendarManager)
                    Text("Select calendars to show in the menu bar")
                        .font(.system(size: 11))
                        .foregroundColor(.secondary)
                        .padding(.top, 4)
                        .frame(maxWidth: .infinity, alignment: .leading)
                }
            }
            
            Section("Reminders") {
                Toggle("Show reminders", isOn: $showReminders)
                
                if showReminders && calendarManager.hasRemindersAccess {
                    ReminderListsView(calendarManager: calendarManager)
                }
                
                if !calendarManager.hasRemindersAccess {
                    SettingsRowView(
                        icon: "lock.shield",
                        title: String(localized: "Reminders Privacy Settings"),
                        action: {
                            if let url = URL(string: "x-apple.systempreferences:com.apple.preference.security?Privacy_Reminders") {
                                NSWorkspace.shared.open(url)
                            }
                        }
                    )
                }
            }
            
            Section("General") {
                Toggle("Launch at Login", isOn: $launchAtLogin)
                    .onChange(of: launchAtLogin) { _, enabled in
                        guard let appDelegate = AppDelegate.instance,
                              appDelegate.isLaunchOnLoginEnabled() != enabled else { return }
                        appDelegate.setLaunchOnLogin(enabled: enabled)
                        // Reflect the real state if registration failed or needs approval.
                        launchAtLogin = appDelegate.isLaunchOnLoginEnabled()
                    }

                Toggle("Show Dock icon", isOn: $showDockIcon)
                    .onChange(of: showDockIcon) { _, value in
                        DockIconManager.apply(showDockIcon: value)
                    }
                
                Stepper(value: $eventsListDaysRange, in: 1...30, step: 1) {
                    Text("Show next \(eventsListDaysRange) days")
                }
                .onChange(of: eventsListDaysRange) { _, _ in
                    calendarManager.refreshVisibleContent(force: false)
                }
                
                Toggle("Show next event in menu bar", isOn: $showNextEventInMenuBar)
                
                Stepper(value: $eventsLabelMaxLength, in: 5...80, step: 5) {
                    Text("max. label length in menu bar: \(eventsLabelMaxLength)")
                }
                .onChange(of: eventsLabelMaxLength) { _, _ in
                    calendarManager.refreshVisibleContent(force: false)
                }

                if showNextEventInMenuBar {
                    Toggle("Include all-day events in menu bar", isOn: $showAllDayEventsInMenuBar)
                        .onChange(of: showAllDayEventsInMenuBar) { _, _ in
                            calendarManager.refreshNextEvent()
                        }
                }
            }
            
            Section("Events") {
                SettingsRowView(
                    icon: "lock.shield",
                    title: String(localized: "Calendar Privacy Settings"),
                    action: {
                        if let url = URL(string: "x-apple.systempreferences:com.apple.preference.security?Privacy_Calendars") {
                            NSWorkspace.shared.open(url)
                        }
                    }
                )
            }

            Section("About") {
                LabeledContent("Version", value: UpdateChecker.currentVersion)
                HStack {
                    if let update = updateChecker.availableUpdate {
                        Text("Version \(update.version) available")
                    }
                    Spacer()
                    Button("Check for Updates…") {
                        Updater.shared.checkNow()
                    }
                }
            }
        }
        .formStyle(.grouped)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }
}
