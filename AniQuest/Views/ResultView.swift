import SwiftUI

struct ResultView: View {
    let score: Int

    var body: some View {
        VStack(spacing: 20) {
            Text("Your Score: \(score)")
                .font(.largeTitle.bold())

            NavigationLink("Home") {
                HomeView()
            }
        }
    }
}
