import Foundation
import SwiftUI
import Charts

struct WaterModel {
    
    var litreCount : Int
    var target : Int
    
    init(
        litreCount : Int = 0,
        target : Int = 2500
    ) {
        self.litreCount = litreCount
        self.target = target
    }
}

struct DayData: Identifiable {
    let id = UUID()
    let date: Date?
    let value: Double
}

let weeklyData: [DayData] = [
    DayData(date: Calendar.current.date(byAdding: .day, value: -6, to: Date()), value: 2.5),
    DayData(date: Calendar.current.date(byAdding: .day, value: -5, to: Date()), value: 2.491),
    DayData(date: Calendar.current.date(byAdding: .day, value: -4, to: Date()), value: 1.303),
    DayData(date: Calendar.current.date(byAdding: .day, value: -3, to: Date()), value: 1.287),
    DayData(date: Calendar.current.date(byAdding: .day, value: -2, to: Date()), value: 2.007),
    DayData(date: Calendar.current.date(byAdding: .day, value: -1, to: Date()), value: 2.104),
    DayData(date: Date(), value: 0)
]

