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

    mutating func addMood(_ moodModel: MoodModel) {
        storedMoods.append(moodModel)
    }
}
