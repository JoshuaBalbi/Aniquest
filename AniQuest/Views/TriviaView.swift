import SwiftUI

struct TriviaView: View {
    @StateObject var vm = TriviaViewModel()

    var body: some View {
        VStack {
            if vm.isFinished {
                ResultView(score: vm.score)
            } else if vm.questions.isEmpty {
                Text("Loading questions...")
            } else {
                VStack {
                    Text(vm.questions[vm.currentIndex].question)
                        .font(.title2)
                        .padding()

                    ForEach(vm.questions[vm.currentIndex].choices, id: \.self) { choice in
                        Button(choice) {
                            vm.submitAnswer(choice)
                        }
                        .padding()
                        .frame(maxWidth: .infinity)
                        .background(Color.blue.opacity(0.2))
                        .cornerRadius(12)
                    }
                }
            }
        }
        .padding()
    }
}
