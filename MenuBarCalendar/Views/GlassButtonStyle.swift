import SwiftUI

extension View {
    /// Applies the Liquid Glass button style on macOS 26 and later,
    /// falling back to the bordered style on earlier systems.
    @ViewBuilder
    func glassButtonStyle() -> some View {
        if #available(macOS 26.0, *) {
            buttonStyle(.glass)
        } else {
            buttonStyle(.bordered)
        }
    }
}
