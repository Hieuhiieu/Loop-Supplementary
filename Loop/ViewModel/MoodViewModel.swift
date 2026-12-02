// SUP Build: Import Foundation to record mood timestamps.
import Foundation
struct MoodViewModel {

    private(set) var storedMoods: [MoodModel] = []

    func response(for moodModel: MoodModel) -> String {

        guard let mood = moodModel.selectedMood else {
            return ""
        }

        if mood.rawValue >= MoodModel.Mood.good.rawValue {
            return "You're on a roll. Channel that spark!"
        } else {
            return "Breathe, this moment will pass"
        }
    }

    // SUP Build: Record the current time when a mood is logged.
    mutating func addMood(_ moodModel: MoodModel) {
        var loggedMood = moodModel
        loggedMood.loggedAt = Date()
        storedMoods.append(loggedMood)
    }
}
