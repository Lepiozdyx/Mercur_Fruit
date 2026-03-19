import SwiftUI

struct BlackToggleStyle: ToggleStyle {

    func makeBody(configuration: Configuration) -> some View {
        let scheenHeight = UIScreen.main.bounds.height
        return ZStack {
            RoundedRectangle(cornerRadius: scheenHeight * 0.02)
                .fill(Color.black.opacity(0.8))
                .frame(width: scheenHeight * 0.068, height: scheenHeight * 0.037)

            Circle()
                .fill(.white)
                .frame(width: scheenHeight * 0.029, height: scheenHeight * 0.029)
                .offset(x: configuration.isOn ? scheenHeight * 0.015 : -(scheenHeight * 0.015))
                .animation(.spring(response: 0.3, dampingFraction: 0.7), value: configuration.isOn)
        }
        .onTapGesture {
            configuration.isOn.toggle()
        }
    }
}
