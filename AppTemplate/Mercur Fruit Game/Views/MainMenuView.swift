import SwiftUI

struct MainMenuView: View {

    var body: some View {
        ZStack {
            Image("mainBG")
                .resizable()
                .ignoresSafeArea()

            VStack(spacing: 0) {
                Spacer()
                    .frame(height: screenHeight * 0.10)

                Image("menuLogo")
                    .resizable()
                    .scaledToFit()
                    .frame(width: screenHeight * 0.40)

                Spacer()
                    .frame(height: screenHeight * 0.06)

                VStack(spacing: screenHeight * 0.016) {
                    NavigationLink(value: AppRoute.category) {
                        Image("playButton")
                            .resizable()
                            .scaledToFit()
                            .frame(width: screenHeight * 0.40)
                            .shadow(color: .black.opacity(0.25), radius: 6, x: 0, y: 4)
                    }

                    NavigationLink(value: AppRoute.settings) {
                        Image("settingsButton")
                            .resizable()
                            .scaledToFit()
                            .frame(width: screenHeight * 0.40)
                            .shadow(color: .black.opacity(0.25), radius: 6, x: 0, y: 4)
                    }

                    NavigationLink(value: AppRoute.instructions) {
                        Image("instructionsButton")
                            .resizable()
                            .scaledToFit()
                            .frame(width: screenHeight * 0.40)
                            .shadow(color: .black.opacity(0.25), radius: 6, x: 0, y: 4)
                    }
                }

                Spacer()
            }
        }
        .toolbar(.hidden, for: .navigationBar)
    }
}

#Preview {
    MainMenuView()
}
