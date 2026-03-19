import SwiftUI

struct InstructionsView: View {

    @Environment(\.dismiss) private var dismiss
    private let steps: [InstructionStep] = [
        InstructionStep(number: 1, emoji: "🎯", title: "Choose a category",          subtitle: "Fruits, Vegetables, or Berries"),
        InstructionStep(number: 2, emoji: "🎮", title: "Choose a game mode",          subtitle: "Guess by Picture or Find the Picture"),
        InstructionStep(number: 3, emoji: "👆", title: "Select the correct answer",   subtitle: "Tap the correct answer on the 5×5 bingo board"),
        InstructionStep(number: 4, emoji: "✨", title: "Create a line of 5 correct answers", subtitle: "Complete a horizontal, vertical, or diagonal line"),
        InstructionStep(number: 5, emoji: "🎉", title: "Win the Bingo!",              subtitle: "Celebrate your victory!"),
    ]

    private let completedCells: Set<[Int]> = [[0,0],[1,1],[2,2],[3,3],[4,4]]

    var body: some View {
        ZStack() {
            Image("howToPlayBg")
                .resizable()
                .ignoresSafeArea()
            VStack(spacing: 0) {
                topFrame
                ScrollView(showsIndicators: false) {
                    VStack(spacing: screenHeight * 0.02) {
                        ForEach(steps) { step in
                            instructionCard(step: step)
                        }
                        
                        bingoBoard
                        
                        Button {
                            dismiss()
                        } label: {
                            Image("backBigButton")
                                .resizable()
                                .scaledToFit()
                                .frame(width: screenHeight * 0.15)
                                .shadow(color: .black.opacity(0.25), radius: 6, x: 0, y: 4)
                        }
                        .padding(.bottom, screenHeight * 0.03)
                    }
                    .padding(.top)
                    .padding(.horizontal, screenHeight * 0.028)
                }
            }
            .ignoresSafeArea(edges: .top)
        }
        .toolbar(.hidden, for: .navigationBar)
    }

    private var topFrame: some View {
        ZStack(alignment: .bottom) {
            Image("settingsTopFrame")
                .resizable()
                .scaledToFit()
                .frame(maxWidth: .infinity)
                .shadow(color: .black.opacity(0.25), radius: 4, x: 0, y: 4)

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

                Text("How to Play")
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

    private func instructionCard(step: InstructionStep) -> some View {
        HStack(spacing: screenHeight * 0.016) {
            ZStack {
                Circle()
                    .fill(Color(red: 0.22, green: 0.75, blue: 0.38))
                    .frame(width: screenHeight * 0.044, height: screenHeight * 0.044)
                Text("\(step.number)")
                    .font(.system(size: screenHeight * 0.016, weight: .bold))
                    .foregroundStyle(.white)
            }
            .frame(maxHeight: .infinity, alignment: .top)
            .padding(.top, screenHeight*0.005)

            VStack(alignment: .leading, spacing: screenHeight*0.01) {
                HStack {
                    Text(step.emoji)
                        .font(.system(size: screenHeight * 0.030))
                    Text(step.title)
                        .font(.system(size: screenHeight * 0.02, weight: .semibold))
                        .foregroundStyle(Color(red: 0.15, green: 0.15, blue: 0.15))
                }
                Text(step.subtitle)
                    .font(.system(size: screenHeight * 0.016, weight: .regular))
                    .foregroundStyle(Color(red: 0.45, green: 0.45, blue: 0.45))
                    .fixedSize(horizontal: false, vertical: true)
                
            }

            Spacer()

            Image(systemName: "checkmark")
                .font(.system(size: screenHeight * 0.020, weight: .bold))
                .foregroundStyle(Color(red: 0.22, green: 0.75, blue: 0.38))
        }
        .padding(.horizontal, screenHeight * 0.020)
        .padding(.vertical, screenHeight * 0.016)
        .frame(maxWidth: .infinity)
        .background(
            RoundedRectangle(cornerRadius: screenHeight * 0.018)
                .fill(.white)
                .shadow(color: .black.opacity(0.5), radius: 6, x: 0, y: 3)
                
        )
    }

    private var bingoBoard: some View {
        VStack(spacing: screenHeight * 0.014) {
            Text("Example Bingo Board")
                .font(.custom("CherryBomb-Regular", size: screenHeight * 0.024))
                .foregroundStyle(Color(red: 0.15, green: 0.15, blue: 0.15))

            VStack(spacing: screenHeight * 0.010) {
                ForEach(0..<5, id: \.self) { row in
                    HStack(spacing: screenHeight * 0.010) {
                        ForEach(0..<5, id: \.self) { col in
                            let isComplete = completedCells.contains([row, col])
                            Image(isComplete ? "completeContainer" : "emptyContainer")
                                .resizable()
                                .scaledToFit()
                                .frame(width: screenHeight * 0.070, height: screenHeight * 0.070)
                        }
                    }
                }
            }

            Text("Complete a diagonal line to win!")
                .font(.system(size: screenHeight * 0.016, weight: .regular))
                .foregroundStyle(Color(red: 0.45, green: 0.45, blue: 0.45))
                .padding(.top, 2)
        }
        .padding(.horizontal, screenHeight * 0.020)
        .padding(.vertical, screenHeight * 0.020)
        .frame(maxWidth: .infinity)
        .background(
            RoundedRectangle(cornerRadius: screenHeight * 0.018)
                .fill(.white)
                .shadow(color: .black.opacity(0.5), radius: 6, x: 0, y: 3)
        )
    }
}

private struct InstructionStep: Identifiable {
    let id = UUID()
    let number: Int
    let emoji: String
    let title: String
    let subtitle: String
}

#Preview {
    InstructionsView()
}
