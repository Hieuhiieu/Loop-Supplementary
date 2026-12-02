// SUP Build: Display logged moods in reverse chronological order.
import SwiftUI

struct MoodHistoryView: View {

   let storedMoods: [MoodModel]

   @Environment(\.dismiss) private var dismiss

   var body: some View {
       NavigationStack {
           Group {
               if storedMoods.isEmpty {
                   VStack(spacing: 12) {
                       Image(systemName: "clock")
                           .font(.system(size: 48))
                           .foregroundStyle(.orange)

                       Text("No moods logged yet")
                           .font(.headline)

                       Text("Your logged moods will appear here.")
                           .font(.subheadline)
                           .foregroundStyle(.secondary)
                   }
                   .padding()
               } else {
                   List {
                       ForEach(
                           storedMoods.indices.reversed(),
                           id: \.self
                       ) { index in
                           let entry = storedMoods[index]

                           HStack(spacing: 16) {
                               Text(entry.selectedMood?.emoji ?? "")
                                   .font(.system(size: 40))

                               VStack(alignment: .leading, spacing: 6) {
                                   Text(entry.selectedMood?.moodName ?? "Unknown")
                                       .font(.headline)

                                   Text(entry.selectedFactor ?? "No factor")
                                       .font(.subheadline)
                                       .foregroundStyle(.secondary)

                                   if let loggedAt = entry.loggedAt {
                                       Text(loggedAt.formatted(
                                           date: .abbreviated,
                                           time: .shortened
                                       ))
                                       .font(.caption)
                                       .foregroundStyle(.secondary)
                                   }
                               }
                           }
                           .padding(.vertical, 8)
                       }
                   }
               }
           }
           .navigationTitle("Mood History")
           .navigationBarTitleDisplayMode(.inline)
           .toolbar {
               ToolbarItem(placement: .confirmationAction) {
                   Button("Done") {
                       dismiss()
                   }
                   .tint(.orange)
               }
           }
       }
   }
}
