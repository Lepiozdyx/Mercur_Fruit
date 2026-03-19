import SwiftUI

struct CategoryView: View {

    @Environment(\.dismiss) private var dismiss
    private struct CategoryItem: Identifiable {
        let id = UUID()
        let category: GameCategory
        let title: String
        let imageName: String
        let gradient: LinearGradient
    }

    private let categories: [CategoryItem] = [
        CategoryItem(
            category: .fruits,
            title: "Fruits",
            imageName: "fruitImage",
            gradient: LinearGradient(
                colors: [
                    Color(red: 1.00, green: 0.44, blue: 0.34),
                    Color(red: 1.00, green: 0.66, blue: 0.27)
                ],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
        ),
        CategoryItem(
            category: .vegetables,
            title: "Vegetables",
            imageName: "vegetablesImage",
            gradient: LinearGradient(
                colors: [
                    Color(red: 0.27, green: 0.83, blue: 0.47),
                    Color(red: 0.16, green: 0.68, blue: 0.34)
                ],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
        ),
        CategoryItem(
            category: .berries,
            title: "Berries",
            imageName: "berriesImage",
            gradient: LinearGradient(
                colors: [
                    Color(red: 0.78, green: 0.31, blue: 0.88),
                    Color(red: 0.92, green: 0.50, blue: 0.94)
                ],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
        )
    ]

    var body: some View {
        ZStack(alignment: .top) {
            Image("categoryBG")
                .resizable()
                .ignoresSafeArea()

            VStack(spacing: screenHeight * 0.026) {
                Spacer()
                    .frame(height: screenHeight * 0.13)

                ForEach(categories) { category in
                    categoryCard(category)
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

                Text("Choose Category")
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

    private func categoryCard(_ category: CategoryItem) -> some View {
        NavigationLink(value: AppRoute.gameMode(category.category)) {
            ZStack(alignment: .bottom) {
                RoundedRectangle(cornerRadius: screenHeight * 0.028)
                    .fill(category.gradient)
                    .frame(height: screenHeight * 0.21)
                    .shadow(color: .black.opacity(0.22), radius: 8, x: 0, y: 5)

                Image(category.imageName)
                    .resizable()
                    .scaledToFit()
                    .frame(height: screenHeight * 0.14)
                    .offset(y: -screenHeight * 0.046)

                Text(category.title)
                    .font(.custom("CherryBomb-Regular", size: screenHeight * 0.038))
                    .foregroundStyle(.white)
                    .shadow(color: .black.opacity(0.25), radius: 3, x: 0, y: 2)
                    .padding(.bottom, screenHeight * 0.018)
            }
            .frame(maxWidth: .infinity)
        }
        .buttonStyle(.plain)
    }
}

#Preview {
    CategoryView()
}
