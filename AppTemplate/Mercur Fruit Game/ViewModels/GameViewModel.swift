import Foundation

final class GameViewModel: ObservableObject {

    @Published var board: [BingoCellModel] = []
    @Published var currentQuestion: GameItem?
    @Published var isBingo = false
    @Published var correctItem: GameItem?
    @Published var elapsedSeconds: Int = 0

    let category: GameCategory
    let mode: GameMode

    var correctCount: Int { board.filter { $0.state == .correct }.count }

    var timeString: String {
        let m = elapsedSeconds / 60
        let s = elapsedSeconds % 60
        return String(format: "%d:%02d", m, s)
    }

    private var isShowingCorrect: Bool { correctItem != nil }
    private var gameTimer: Timer?

    init(category: GameCategory, mode: GameMode) {
        self.category = category
        self.mode = mode
        setupGame()
    }

    deinit {
        gameTimer?.invalidate()
    }

    func tap(_ cell: BingoCellModel) {
        guard !isBingo, !isShowingCorrect else { return }
        guard let question = currentQuestion else { return }
        guard let idx = board.firstIndex(where: { $0.id == cell.id }) else { return }
        guard board[idx].state == .normal else { return }

        if board[idx].item.id == question.id {
            board[idx].state = .correct
            SoundManager.shared.playCorrect()
            HapticManager.correctFeedback()
            let answeredItem = board[idx].item
            let wasBingo = checkBingo()

            DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) { [weak self] in
                guard let self else { return }
                self.correctItem = answeredItem

                DispatchQueue.main.asyncAfter(deadline: .now() + 2.0) { [weak self] in
                    guard let self else { return }
                    self.correctItem = nil
                    if wasBingo {
                        self.stopTimer()
                        self.isBingo = true
                        SoundManager.shared.playWin()
                    } else {
                        self.pickNextQuestion()
                    }
                }
            }
        } else {
            board[idx].state = .wrong
            SoundManager.shared.playWrong()
            HapticManager.wrongFeedback()
        }
    }

    func restart() {
        correctItem = nil
        isBingo = false
        setupGame()
    }

    private func setupGame() {
        let items = GameData.items(for: category).shuffled()
        board = items.map { BingoCellModel(item: $0) }
        pickNextQuestion()
        startTimer()
    }

    private func pickNextQuestion() {
        currentQuestion = board.filter { $0.state == .normal }.randomElement()?.item
    }

    private func checkBingo() -> Bool {
        let s = 5
        for row in 0..<s {
            if (0..<s).allSatisfy({ board[row * s + $0].state == .correct }) { return true }
        }
        for col in 0..<s {
            if (0..<s).allSatisfy({ board[$0 * s + col].state == .correct }) { return true }
        }
        if (0..<s).allSatisfy({ board[$0 * s + $0].state == .correct }) { return true }
        if (0..<s).allSatisfy({ board[$0 * s + (s - 1 - $0)].state == .correct }) { return true }
        return false
    }

    private func startTimer() {
        elapsedSeconds = 0
        gameTimer?.invalidate()
        gameTimer = Timer.scheduledTimer(withTimeInterval: 1, repeats: true) { [weak self] _ in
            self?.elapsedSeconds += 1
        }
        RunLoop.main.add(gameTimer!, forMode: .common)
    }

    private func stopTimer() {
        gameTimer?.invalidate()
        gameTimer = nil
    }
}
