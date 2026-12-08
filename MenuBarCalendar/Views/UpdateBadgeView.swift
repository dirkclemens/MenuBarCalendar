//
// UpdateBadgeView.swift
//

import SwiftUI
import UpdateKit

/// Small footer hint shown when a newer version is available.
struct UpdateBadgeView: View {
    let update: UpdateChecker.AvailableUpdate

    private var title: String {
        String(localized: "Version \(update.version) available")
    }

    var body: some View {
        Button {
            Updater.shared.checkNow()
        } label: {
            Label(title, systemImage: "arrow.down.circle")
                .font(.system(size: 11))
        }
        .glassButtonStyle()
        .help(title)
    }
}
