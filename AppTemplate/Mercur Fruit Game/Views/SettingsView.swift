import SwiftUI

struct SettingsView: View {

    @Environment(\.dismiss) private var dismiss
    @AppStorage("isSoundEnabled")     private var isSoundEnabled     = true
    @AppStorage("isVibrationEnabled") private var isVibrationEnabled = true

    var body: some View {
        ZStack(alignment: .top) {
            Image("settingsBg")
                .resizable()
                .ignoresSafeArea()

            VStack(spacing: screenHeight * 0.022) {
                Spacer()

                settingRow(
                    icon: "speaker.wave.2.fill",
                    title: "Sound",
                    subtitle: "Enable game sounds",
                    isOn: $isSoundEnabled
                )
                settingRow(
                    icon: "dot.radiowaves.right",
                    title: "Vibration",
                    subtitle: "Enable haptic feedback",
                    isOn: $isVibrationEnabled
                )

                Button {
                    dismiss()
                } label: {
                    Image("backToMenuButton")
                        .resizable()
                        .scaledToFit()
                        .frame(width: screenHeight * 0.25)
                        .shadow(color: .black.opacity(0.25), radius: 6, x: 0, y: 4)
                }
                .padding(.top, screenHeight * 0.008)

                Spacer()
                    .frame(height: screenHeight * 0.28)
            }

            topFrame
        }
        .toolbar(.hidden, for: .navigationBar)
    }

    private var topFrame: some View {
        ZStack(alignment: .bottom) {
            Image("settingsTopFrame")
                .resizable()
                .scaledToFit()
                .frame(maxWidth: .infinity)

            HStack {
                Button {
                    dismiss()
                } label: {
                    Image("backButton")
                        .resizable()
                        .scaledToFit()
                        .frame(height: screenHeight * 0.04)
                }

                Spacer()

                Text("Settings")
                    .font(.custom("CherryBomb-Regular", size: screenHeight * 0.034))
                    .foregroundStyle(.white)

                Spacer()

                Image("backButton")
                    .resizable()
                    .scaledToFit()
                    .frame(height: screenHeight * 0.04)
                    .opacity(0)
            }
            .padding(.horizontal, screenHeight * 0.028)
            .padding(.bottom, screenHeight * 0.01)
        }
        .ignoresSafeArea(edges: .top)
    }

    private func settingRow(icon: String, title: String, subtitle: String, isOn: Binding<Bool>) -> some View {
        ZStack {
            Image("settingFrame")
                .resizable()
                .scaledToFit()
                .frame(width: screenHeight * 0.38)
                .shadow(color: .black.opacity(0.2), radius: 5, x: 0, y: 3)

            HStack(spacing: screenHeight * 0.014) {
                Image(systemName: icon)
                    .font(.system(size: screenHeight * 0.025, weight: .semibold))
                    .foregroundStyle(.white)
                    .frame(width: screenHeight * 0.030)

                VStack(alignment: .leading, spacing: 2) {
                    Text(title)
                        .font(.custom("CherryBomb-Regular", size: screenHeight * 0.024))
                        .foregroundStyle(.white)
                    Text(subtitle)
                        .font(.custom("CherryBomb-Regular", size: screenHeight * 0.016))
                        .foregroundStyle(.white.opacity(0.75))
                }

                Spacer()

                Toggle("", isOn: isOn)
                    .toggleStyle(BlackToggleStyle())
                    .labelsHidden()
            }
            .frame(width: screenHeight * 0.30)
        }
    }
}

#Preview {
    SettingsView()
}
