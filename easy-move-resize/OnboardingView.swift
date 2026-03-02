import SwiftUI

struct OnboardingView: View {
    var onOpenSettings: () -> Void
    var onQuit: () -> Void
    var debugText: String?

    @Environment(\.controlActiveState) private var controlActiveState

    var body: some View {
        VStack(spacing: 0) {
            // App icon
            Spacer(minLength: 16)
            Image("AppIcon-Purple")
                .resizable()
                .frame(width: 80, height: 80)
                .padding(.bottom, 16)
            Spacer(minLength: 16)

            // Title
            Text("Welcome to Easy Move+Resize")
                .font(.system(size: 22, weight: .bold))
                .padding(.bottom, 8)

            // Subtitle
            Text("Move and resize windows effortlessly using\nmodifier keys and your mouse.")
                .font(.system(size: 13))
                .foregroundStyle(.secondary)
                .multilineTextAlignment(.center)
                .padding(.bottom, 28)

            // Permission steps
            VStack(alignment: .leading, spacing: 16) {
                stepRow(
                    number: 1,
                    icon: "gearshape",
                    title: "Open System Settings",
                    description: "Go to Privacy & Security"
                )
                stepRow(
                    number: 2,
                    icon: "lock.shield",
                    title: "Select Accessibility",
                    description: "Find Easy Move+Resize in the list"
                )
                stepRow(
                    number: 3,
                    icon: "checkmark.circle",
                    title: "Enable Access",
                    description: "Toggle the switch on, then return here"
                )
            }
            .padding(.horizontal, 32)
            .padding(.vertical, 20)
            .frame(maxWidth: .infinity)
            .background(
                RoundedRectangle(cornerRadius: 10)
                    .fill(.quaternary.opacity(0.5))
            )
            .padding(.horizontal, 36)

            Spacer()

            // Debug line for troubleshooting accessibility state.
            // if let debugText {
            //     Text(debugText)
            //         .font(.system(size: 10))
            //         .foregroundStyle(.secondary)
            //         .multilineTextAlignment(.center)
            //         .padding(.horizontal, 24)
            //         .padding(.bottom, 8)
            // }

            // Buttons
            VStack(spacing: 10) {
                if controlActiveState == .inactive {
                    Button(action: onOpenSettings) {
                        Text("Open System Settings")
                            .frame(maxWidth: .infinity)
                    }
                    .buttonStyle(.bordered)
                    .controlSize(.large)
                } else {
                    Button(action: onOpenSettings) {
                        Text("Open System Settings")
                            .frame(maxWidth: .infinity)
                    }
                    .buttonStyle(.borderedProminent)
                    .controlSize(.large)
                }

                Button(action: onQuit) {
                    Text("Quit")
                        .frame(maxWidth: .infinity)
                }
                .buttonStyle(.bordered)
                .controlSize(.large)
            }
            .padding(.top, 16)
            .padding(.horizontal, 36)
            .padding(.bottom, 32)
        }
        .frame(minWidth: 420, minHeight: 480)
    }

    private func stepRow(number: Int, icon: String, title: String, description: String) -> some View {
        HStack(spacing: 14) {
            Image(systemName: icon)
                .font(.system(size: 20))
                .foregroundStyle(.blue)
                .frame(width: 32, height: 32)

            VStack(alignment: .leading, spacing: 2) {
                Text(title)
                    .font(.system(size: 13, weight: .semibold))
                Text(description)
                    .font(.system(size: 12))
                    .foregroundStyle(.secondary)
            }
        }
    }
}

#Preview {
    OnboardingView(
        onOpenSettings: {},
        onQuit: {},
        debugText: "AX trusted: false\nBundle: /path/to/app"
    )
}
