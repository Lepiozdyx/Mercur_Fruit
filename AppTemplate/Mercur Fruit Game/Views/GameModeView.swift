import SwiftUI

struct GameModeView: View {

    @Environment(\.dismiss) private var dismiss
    let category: GameCategory

    private struct ModeItem: Identifiable {
        let id = UUID()
        let mode: GameMode
        let imageName: String
        let subtitle: String
        let gradient: LinearGradient
    }

    private let modes: [ModeItem] = [
        ModeItem(
            mode: .guessByPicture,
            imageName: "guesPicture",
            subtitle: "See a picture and select the correct name",
            gradient: LinearGradient(
                colors: [
                    Color(red: 0.30, green: 0.67, blue: 0.98),
                    Color(red: 0.31, green: 0.89, blue: 0.76)
                ],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
        ),
        ModeItem(
            mode: .findThePicture,
            imageName: "findPicture",
            subtitle: "See a name and select the correct picture",
            gradient: LinearGradient(
                colors: [
                    Color(red: 0.61, green: 0.35, blue: 0.95),
                    Color(red: 0.91, green: 0.12, blue: 0.55)
                ],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
        )
    ]

    var body: some View {
        ZStack(alignment: .top) {
            Image("modeBg")
                .resizable()
                .ignoresSafeArea()

            VStack(spacing: screenHeight * 0.034) {
                Spacer()
                    .frame(height: screenHeight * 0.14)

                ForEach(modes) { item in
                    modeCard(item)
                }

                Spacer()
            }
            .padding(.horizontal, screenHeight * 0.038)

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

                Text("Choose Game Mode")
                    .font(.custom("CherryBomb-Regular", size: screenHeight * 0.032))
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

    private func modeCard(_ item: ModeItem) -> some View {
        NavigationLink(value: AppRoute.game(category, item.mode)) {
            ZStack {
                RoundedRectangle(cornerRadius: screenHeight * 0.028)
                    .fill(item.gradient)
                    .shadow(color: .black.opacity(0.22), radius: 8, x: 0, y: 5)

                VStack(spacing: screenHeight * 0.018) {
                        Image(item.imageName)
                            .resizable()
                            .scaledToFit()
                            .frame(width: screenHeight * 0.1)

                    Text(item.mode.rawValue)
                        .font(.custom("CherryBomb-Regular", size: screenHeight * 0.034))
                        .foregroundStyle(.white)
                        .shadow(color: .black.opacity(0.2), radius: 2, x: 0, y: 1)

                    Text(item.subtitle)
                        .font(.system(size: screenHeight * 0.02, weight: .regular))
                        .foregroundStyle(.white.opacity(0.92))
                        .multilineTextAlignment(.center)
                        .fixedSize(horizontal: false, vertical: true)
                        .padding(.horizontal, screenHeight * 0.02)
                }
                .padding(.vertical, screenHeight * 0.032)
            }
            .frame(maxWidth: .infinity)
            .frame(height: screenHeight * 0.26)
        }
        .buttonStyle(.plain)
    }
}

#Preview {
    GameModeView(category: .fruits)
}
