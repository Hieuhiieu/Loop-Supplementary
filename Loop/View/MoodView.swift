
import SwiftUI

struct MoodView: View {
    
    @Binding var moodModel: MoodModel
    @State private var viewModel = MoodViewModel()
    @State private var showingMoodSheet = false
    
    // SUP Build: Control the presentation of the mood history sheet.
    @State private var showingMoodHistory = false
    
    var body: some View {
        ZStack(alignment: .top) {
            VStack(spacing: 0) {
                
                // Brain icon
                ZStack {
                    Circle()
                        .fill(Color.white)
                        .frame(width: 72, height: 72)
                    
                    Image(systemName: "brain.head.profile")
                        .font(.system(size: 32))
                        .foregroundStyle(.orange)
                }
                .padding(.top)
                
                Spacer()
                    .frame(height: 15)
                
                // Top Text
                VStack(spacing: 12) {
                    Text("How are you feeling today?")
                        .font(.system(size: 27, weight: .regular))
                        .foregroundStyle(.white)
                    
                    Text("Your mood matters")
                        .font(.system(size: 38, weight: .bold))
                        .foregroundStyle(.white)
                    
                    Text("Let's check in")
                        .font(.system(size: 25, weight: .bold))
                        .italic()
                        .foregroundStyle(Color(red: 0.45, green: 0.35, blue: 0.12))
                }
                
                // SUP Build: Place the history button above the mood grid
                // so it remains visible above the tab bar.
                Button {
                    showingMoodHistory = true
                } label: {
                    Label("View Mood History", systemImage: "clock")
                        .font(.system(size: 18, weight: .semibold))
                        .foregroundStyle(.white)
                        .padding(.horizontal, 16)
                        .frame(minHeight: 44)
                        .background(Color.black.opacity(0.35))
                        .clipShape(Capsule())
                }
                .padding(.top, 12)
                
                // SUP Build: Reduce spacing to accommodate the history button.
                Spacer()
                    .frame(height: 16)
                
                // SUP Build: Reduce vertical grid spacing to keep
                // all mood buttons visible above the tab bar.
                LazyVGrid(
                    columns: [
                        GridItem(.flexible(), spacing: 35),
                        GridItem(.flexible(), spacing: 35)
                    ],
                    spacing: 20
                ) {
                    ForEach(MoodModel.Mood.allCases) { mood in
                        MoodButton(
                            mood: mood,
                            isSelected: moodModel.selectedMood == mood
                        ) {
                            moodModel.selectedMood = mood
                            moodModel.selectedFactor = nil
                            showingMoodSheet = true
                        }
                    }
                }
                .padding(.horizontal, 65)
                
                Spacer()
            }
        }
        .background(Color.orange.opacity(0.8))
        .sheet(isPresented: $showingMoodSheet) {
            MoodFactorSheet(
                moodModel: $moodModel,
                viewModel: $viewModel
            )
            .presentationDetents([.large])
            .presentationDragIndicator(.visible)
        }
        
        // SUP Build: Present mood history using existing stored moods.
        .sheet(isPresented: $showingMoodHistory) {
            MoodHistoryView(storedMoods: viewModel.storedMoods)
                .presentationDetents([.large])
                .presentationDragIndicator(.visible)
        }
    }
}

// custom view for reusable button
struct MoodButton: View {
    let mood: MoodModel.Mood
    let isSelected: Bool
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            ZStack {
                Circle()
                    .fill(isSelected ? Color.gray.opacity(0.45) : Color.white)
                    .frame(width: 125, height: 125)
                
                // Emoji placeholder
                Text(mood.emoji)
                    .font(.system(size: 70))
            }
        }
    }
}
