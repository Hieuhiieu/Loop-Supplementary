// SUP Build: Import Foundation for mood timestamps.
import Foundation
struct MoodModel {

    enum Mood: Int, CaseIterable, Identifiable {

        case verySad = 1
        case sad
        case neutral
        case good
        case happy
        case veryHappy

        var id: Int {
            rawValue
        }

        var moodName: String {
            switch self {
            case .verySad:
                return "Very Sad"
            case .sad:
                return "Sad"
            case .neutral:
                return "Neutral"
            case .good:
                return "Good"
            case .happy:
                return "Happy"
            case .veryHappy:
                return "Very Happy"
            }
        }

        var emoji: String {
            switch self {
            case .verySad:
                return "😞"
            case .sad:
                return "🙁"
            case .neutral:
                return "😐"
            case .good:
                return "🙂"
            case .happy:
                return "😄"
            case .veryHappy:
                return "😆"
            }
        }
    }

    enum SadMoodFactor: String, CaseIterable, Identifiable {
        case deadlines = "Deadlines"
        case socialStress = "Social stress"
        case uncertainty = "Uncertainty"
        case healthConcerns = "Health concerns"
        case overthinking = "Overthinking"
        case other = "Other"

        var id: String {
            rawValue
        }
    }

    enum HappyMoodFactor: String, CaseIterable, Identifiable {
        case work = "Work Completed"
        case socialActivity = "Social Activity"
        case confidence = "Confidence"
        case goodHealth = "Good Health"
        case calmness = "Feeling Calm"
        case other = "Other"

        var id: String {
            rawValue
        }
    }

    var selectedMood: Mood?
    var selectedFactor: String?
    
    // SUP Build: Store the time when a mood is logged.
    var loggedAt: Date? = nil
    
    init(
        selectedMood: Mood? = nil,
        selectedFactor: String? = nil
    ) {
        self.selectedMood = selectedMood
        self.selectedFactor = selectedFactor
    }
}
