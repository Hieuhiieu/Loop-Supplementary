import Foundation

struct StepsModel {
    
    // Currently selected mood
    var stepCount : Int
    var target : Int
    
    init(
        stepCount : Int = 5500,
        target : Int = 10000
    ) {
        self.stepCount = stepCount
        self.target = target
    }
}
