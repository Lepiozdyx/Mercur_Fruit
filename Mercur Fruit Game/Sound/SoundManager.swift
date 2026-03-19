import AVFoundation

final class SoundManager {

    static let shared = SoundManager()

    private var correctPlayer: AVAudioPlayer?
    private var wrongPlayer: AVAudioPlayer?
    private var winPlayer: AVAudioPlayer?

    private var isSoundEnabled: Bool {
        UserDefaults.standard.object(forKey: "isSoundEnabled") as? Bool ?? true
    }

    private init() {
        configureAudioSession()
        preparePlayer(resource: "correctSound", player: &correctPlayer)
        preparePlayer(resource: "wrongSound",   player: &wrongPlayer)
        preparePlayer(resource: "winSound",     player: &winPlayer)
    }

    private func configureAudioSession() {
        try? AVAudioSession.sharedInstance().setCategory(.ambient, mode: .default, options: .mixWithOthers)
        try? AVAudioSession.sharedInstance().setActive(true)
    }

    private func preparePlayer(resource: String, player: inout AVAudioPlayer?) {
        guard let url = Bundle.main.url(forResource: resource, withExtension: "mp3") else { return }
        player = try? AVAudioPlayer(contentsOf: url)
        player?.prepareToPlay()
    }

    func playCorrect() {
        play(player: correctPlayer)
    }

    func playWrong() {
        play(player: wrongPlayer)
    }

    func playWin() {
        play(player: winPlayer)
    }

    private func play(player: AVAudioPlayer?) {
        guard isSoundEnabled else { return }
        player?.currentTime = 0
        player?.play()
    }
}
