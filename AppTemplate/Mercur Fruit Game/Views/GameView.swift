import SwiftUI

struct GameView: View {

    @Environment(\.dismiss) private var dismiss
    @EnvironmentObject private var router: AppRouter
    @StateObject private var vm: GameViewModel

    init(category: GameCategory, mode: GameMode) {
        _vm = StateObject(wrappedValue: GameViewModel(category: category, mode: mode))
    }

    var body: some View {
        ZStack {
            Image(vm.category.backgroundName)
                .resizable()
                .ignoresSafeArea()

            VStack(spacing: 0) {
                topFrame
                VStack(spacing: screenHeight * 0.014) {
                    questionPanel
                        .padding(.top, screenHeight * 0.014)
                    bingoGrid
                }
                .padding(.horizontal, screenHeight * 0.018)
                Spacer()
            }
            .ignoresSafeArea(edges: .top)

            if vm.correctItem != nil {
                Color.black.opacity(0.58)
                    .ignoresSafeArea()
                    .transition(.opacity)
            }

            if let item = vm.correctItem {
                correctAnswerFrame(item: item)
                    .transition(.asymmetric(
                        insertion: .opacity.combined(with: .scale(scale: 0.88)),
                        removal:   .opacity.combined(with: .scale(scale: 0.88))
                    ))
            }

            if vm.isBingo {
                winScreen
                    .transition(.opacity)
            }
        }
        .animation(.spring(response: 0.42, dampingFraction: 0.70), value: vm.correctItem?.id)
        .animation(.easeInOut(duration: 0.40), value: vm.isBingo)
        .toolbar(.hidden, for: .navigationBar)
    }

    // MARK: - Top frame

    private var topFrame: some View {
        ZStack(alignment: .bottom) {
            Image("settingsTopFrame")
                .resizable()
                .scaledToFit()
                .frame(maxWidth: .infinity)

            HStack {
                Button { dismiss() } label: {
                    Image("backButton")
                        .resizable()
                        .scaledToFit()
                        .frame(height: screenHeight * 0.04)
                }

                Spacer()

                Text(vm.category.rawValue.uppercased())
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
    }

    // MARK: - Question panel

    private var questionPanel: some View {
        ZStack {
            RoundedRectangle(cornerRadius: screenHeight * 0.025)
                .fill(Color(red: 0.99, green: 0.97, blue: 0.94))
                .shadow(color: .black.opacity(0.10), radius: 6, x: 0, y: 3)

            if let question = vm.currentQuestion {
                Group {
                    if vm.mode == .guessByPicture {
                        VStack(spacing: screenHeight * 0.014) {
                            Text("What is this?")
                                .font(.system(size: screenHeight * 0.022, weight: .semibold))
                                .foregroundStyle(Color(red: 0.2, green: 0.2, blue: 0.2))

                            ZStack {
                                RoundedRectangle(cornerRadius: screenHeight * 0.020)
                                    .fill(.white)
                                    .shadow(color: .black.opacity(0.10), radius: 4, x: 0, y: 2)

                                Image(question.imageName)
                                    .resizable()
                                    .scaledToFit()
                                    .padding(screenHeight * 0.012)
                            }
                            .frame(width: screenHeight * 0.17, height: screenHeight * 0.17)
                        }
                        .padding(.vertical, screenHeight * 0.020)
                    } else {
                        Text("Which picture shows \"\(question.name)\"?")
                            .font(.system(size: screenHeight * 0.022, weight: .semibold))
                            .foregroundStyle(Color(red: 0.2, green: 0.2, blue: 0.2))
                            .multilineTextAlignment(.center)
                            .padding(.horizontal, screenHeight * 0.030)
                            .padding(.vertical, screenHeight * 0.022)
                    }
                }
                .id(question.id)
                .transition(
                    .asymmetric(
                        insertion: .opacity.combined(with: .scale(scale: 0.88, anchor: .center)),
                        removal:   .opacity.combined(with: .scale(scale: 0.88, anchor: .center))
                    )
                )
            }
        }
        .frame(maxWidth: .infinity)
        .animation(.spring(response: 0.38, dampingFraction: 0.72), value: vm.currentQuestion?.id)
    }

    // MARK: - Bingo grid

    private var bingoGrid: some View {
        let spacing = screenHeight * 0.009
        let columns = Array(repeating: GridItem(.flexible(), spacing: spacing), count: 5)

        return LazyVGrid(columns: columns, spacing: spacing) {
            ForEach(vm.board) { cell in
                GameCellView(cell: cell, mode: vm.mode)
                    .aspectRatio(1.0, contentMode: .fit)
                    .onTapGesture { vm.tap(cell) }
            }
        }
    }

    // MARK: - Correct answer overlay

    private func correctAnswerFrame(item: GameItem) -> some View {
        ZStack(alignment: .center) {
                Image("correctFrame")
                    .resizable()
                    .scaledToFit()
                    .frame(width: screenHeight * 0.36)

                VStack(spacing: screenHeight * 0.008) {
                    Image(item.imageName)
                        .resizable()
                        .scaledToFit()
                        .frame(height: screenHeight * 0.12)

                    Text("Correct!")
                        .font(.custom("CherryBomb-Regular", size: screenHeight * 0.026))
                        .foregroundStyle(Color(red: 0.18, green: 0.72, blue: 0.22))
                        .shadow(color: .black.opacity(0.15), radius: 2, x: 0, y: 1)

                    Text("This is \(item.name)")
                        .font(.system(size: screenHeight * 0.014, weight: .semibold))
                        .foregroundStyle(.white)
                        .shadow(color: .black.opacity(0.30), radius: 2, x: 0, y: 1)
                }
                .padding(.top, screenHeight * 0.01)
        }
    }

    // MARK: - Win screen

    private var winScreen: some View {
        ZStack {
            Image("winBg")
                .resizable()
                .ignoresSafeArea()

            VStack(spacing: 0) {
                Spacer()

                Image("youWinText")
                    .resizable()
                    .scaledToFit()
                    .frame(maxWidth: .infinity)
                    .padding(.horizontal, screenHeight * 0.010)

                statsCard
                    .padding(.horizontal, screenHeight * 0.038)
                    .padding(.top, screenHeight * 0.016)

                VStack(spacing: screenHeight * 0.014) {
                    Button { vm.restart() } label: {
                        Image("playAgainButton")
                            .resizable()
                            .scaledToFit()
                            .frame(maxWidth: .infinity)
                    }

                    Button { router.popToCategory() } label: {
                        Image("choseCategoryButton")
                            .resizable()
                            .scaledToFit()
                            .frame(maxWidth: .infinity)
                    }

                    Button { router.popToRoot() } label: {
                        Image("mainMenuButton")
                            .resizable()
                            .scaledToFit()
                            .frame(maxWidth: .infinity)
                    }
                }
                .padding(.horizontal, screenHeight * 0.038)
                .padding(.top, screenHeight * 0.018)

                Spacer()
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
        }
    }

    private var statsCard: some View {
        VStack(spacing: 0) {
            Text("Game Stats")
                .font(.system(size: screenHeight * 0.024, weight: .bold))
                .foregroundStyle(Color(red: 0.12, green: 0.12, blue: 0.18))
                .frame(maxWidth: .infinity, alignment: .center)
                .padding(.vertical, screenHeight * 0.016)

            Divider()

            statRow(
                label: "Products Guessed",
                value: "\(vm.correctCount)",
                valueColor: Color(red: 0.22, green: 0.72, blue: 0.38)
            )

            Divider()

            statRow(
                label: "Time Played",
                value: vm.timeString,
                valueColor: Color(red: 0.31, green: 0.67, blue: 0.98)
            )
        }
        .background(
            RoundedRectangle(cornerRadius: screenHeight * 0.022)
                .fill(.white)
                .shadow(color: .black.opacity(0.10), radius: 8, x: 0, y: 4)
        )
        .clipShape(RoundedRectangle(cornerRadius: screenHeight * 0.022))
    }

    private func statRow(label: String, value: String, valueColor: Color) -> some View {
        HStack {
            Text(label)
                .font(.system(size: screenHeight * 0.020, weight: .regular))
                .foregroundStyle(Color(red: 0.28, green: 0.28, blue: 0.32))
            Spacer()
            Text(value)
                .font(.system(size: screenHeight * 0.028, weight: .bold))
                .foregroundStyle(valueColor)
        }
        .padding(.horizontal, screenHeight * 0.024)
        .padding(.vertical, screenHeight * 0.014)
    }
}

// MARK: - Game Cell

private struct GameCellView: View {

    let cell: BingoCellModel
    let mode: GameMode

    @State private var scale: CGFloat = 1.0
    @State private var shakeOffset: CGFloat = 0
    @State private var checkmarkScale: CGFloat = 0

    var body: some View {
        ZStack {
            RoundedRectangle(cornerRadius: screenHeight * 0.016)
                .fill(.white)

            RoundedRectangle(cornerRadius: screenHeight * 0.016)
                .fill(LinearGradient(
                    colors: [Color(red: 0.22, green: 0.80, blue: 0.40), Color(red: 0.10, green: 0.64, blue: 0.26)],
                    startPoint: .topLeading, endPoint: .bottomTrailing
                ))
                .opacity(cell.state == .correct ? 1 : 0)
                .animation(.easeInOut(duration: 0.28), value: cell.state)

            RoundedRectangle(cornerRadius: screenHeight * 0.016)
                .fill(LinearGradient(
                    colors: [Color(red: 0.95, green: 0.28, blue: 0.28), Color(red: 0.78, green: 0.10, blue: 0.10)],
                    startPoint: .topLeading, endPoint: .bottomTrailing
                ))
                .opacity(cell.state == .wrong ? 1 : 0)
                .animation(.easeInOut(duration: 0.28), value: cell.state)

            cellContent
                .opacity(cell.state == .normal ? 1.0 : 0.55)
                .animation(.easeInOut(duration: 0.22), value: cell.state)

            if cell.state == .correct {
                Image(systemName: "checkmark")
                    .font(.system(size: screenHeight * 0.024, weight: .bold))
                    .foregroundStyle(.white)
                    .shadow(color: .black.opacity(0.20), radius: 2, x: 0, y: 1)
                    .scaleEffect(checkmarkScale)
                    .onAppear {
                        checkmarkScale = 0
                        withAnimation(.spring(response: 0.35, dampingFraction: 0.45)) {
                            checkmarkScale = 1.0
                        }
                    }
            }
        }
        .scaleEffect(scale)
        .offset(x: shakeOffset)
        .shadow(color: .black.opacity(0.12), radius: 3, x: 0, y: 2)
        .onChange(of: cell.state) { _, newState in
            switch newState {
            case .correct:
                withAnimation(.spring(response: 0.18, dampingFraction: 0.38)) {
                    scale = 1.16
                }
                DispatchQueue.main.asyncAfter(deadline: .now() + 0.18) {
                    withAnimation(.spring(response: 0.26, dampingFraction: 0.62)) {
                        scale = 1.0
                    }
                }

            case .wrong:
                withAnimation(.spring(response: 0.10, dampingFraction: 0.3)) {
                    shakeOffset = -9
                }
                DispatchQueue.main.asyncAfter(deadline: .now() + 0.10) {
                    withAnimation(.spring(response: 0.10, dampingFraction: 0.3)) {
                        shakeOffset = 9
                    }
                }
                DispatchQueue.main.asyncAfter(deadline: .now() + 0.20) {
                    withAnimation(.spring(response: 0.10, dampingFraction: 0.3)) {
                        shakeOffset = -6
                    }
                }
                DispatchQueue.main.asyncAfter(deadline: .now() + 0.30) {
                    withAnimation(.spring(response: 0.22, dampingFraction: 0.7)) {
                        shakeOffset = 0
                    }
                }

            case .normal:
                break
            }
        }
    }

    @ViewBuilder
    private var cellContent: some View {
        if mode == .findThePicture {
            Image(cell.item.imageName)
                .resizable()
                .scaledToFit()
                .padding(screenHeight * 0.009)
        } else {
            Text(cell.item.name)
                .font(.system(size: screenHeight * 0.015, weight: .medium))
                .foregroundStyle(cell.state == .normal
                    ? Color(red: 0.18, green: 0.18, blue: 0.18)
                    : .white)
                .multilineTextAlignment(.center)
                .minimumScaleFactor(0.65)
                .lineLimit(2)
                .padding(screenHeight * 0.006)
        }
    }
}

#Preview {
    GameView(category: .fruits, mode: .findThePicture)
}
