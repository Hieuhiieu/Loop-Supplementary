import SwiftUI

struct MoodFactorSheet: View {
    
    @Binding var moodModel: MoodModel
    @Binding var viewModel: MoodViewModel
    @Environment(\.dismiss) private var dismiss
    
    var body: some View {
        VStack(spacing: 0) {
            Spacer()
                .frame(height: 25)
            
            if let mood = moodModel.selectedMood {
                
                // Mood icon
                ZStack {
                    Circle()
                        .fill(Color.orange)
                        .frame(width: 150, height: 150)
                    
                    Text(mood.emoji)
                        .font(.system(size: 100))
                }
                
                Spacer()
                    .frame(height: 100)
                
                Text(mood.moodName)
                    .font(.system(size: 32, weight: .bold))
                
                Spacer()
                    .frame(height: 10)
                
                Text(viewModel.response(for: moodModel))
                    .font(.system(size: 20))
                    .italic()
                    .foregroundStyle(.gray)
            }
            
            
            Spacer()
                .frame(height: 55)
            
            
            // Question
            
            Text("What's affecting your mood?")
                .font(.system(size: 24))
                .multilineTextAlignment(.center)
            
            
            Spacer()
                .frame(height: 30)
            
            
            // Factors
            
            LazyVGrid(
                columns: [
                    GridItem(.flexible()),
                    GridItem(.flexible())
                ],
                spacing: 18
            ) {
                
                ForEach(moodFactorOptions, id: \.self) { factor in
                    
                    Button {
                        moodModel.selectedFactor = factor
                    } label: {
                        Text(factor)
                            .font(.system(size: 18))
                            .foregroundStyle(.black)
                            .frame(maxWidth: .infinity)
                            .frame(height: 55)
                            .background(
                                moodModel.selectedFactor == factor
                                ? Color.orange.opacity(0.3)
                                : Color.gray.opacity(0.12)
                            )
                            .clipShape(Capsule())
                    }
                }
            }

            Spacer()
            
            // Add Mood
            Button {
                viewModel.addMood(moodModel)
                dismiss()
            } label: {
                Text("Add Mood")
                    .font(.system(size: 20, weight: .bold))
                    .foregroundStyle(.white)
                    .frame(width: 290, height: 60)
                    .background(Color.orange)
                    .clipShape(Capsule())
            }
            
            
            Spacer()
                .frame(height: 30)
        }
        .padding(.horizontal, 35)
    }
    
    private var moodFactorOptions: [String] {
        guard let mood = moodModel.selectedMood else {
            return []
        }
        
        switch mood {
        case .verySad, .sad, .neutral:
            return MoodModel.SadMoodFactor.allCases.map(\.rawValue)
        case .good, .happy, .veryHappy:
            return MoodModel.HappyMoodFactor.allCases.map(\.rawValue)
        }
    }
}
