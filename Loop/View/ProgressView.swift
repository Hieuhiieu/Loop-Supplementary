//
//  ProgressView.swift
//  Loop
//
//
//

import SwiftUI
import Charts


struct ProgressView: View {
    @Binding var userWater: WaterModel
    
    // SUP Fix: Use the current water intake for today's
    // chart entry instead of the hard-coded zero value.
    private var updatedWeeklyData: [DayData] {
        Array(weeklyData.dropLast()) + [
            DayData(
                date: Date(),
                value: Double(userWater.litreCount) / 1000.0
            )
        ]
    }

    let waterBlue = Color(red: 0.66, green: 0.79, blue: 0.97)
    var body: some View {
        VStack {
            Text("Progress Analysis")
                .font(.title)
                .fontWeight(.bold)
                .padding()
            Text("Weekly History")
                .font(.title2)
                .padding(.bottom, 70)
            ZStack(alignment: .bottom) {
                RoundedRectangle(cornerRadius: 15)
                    .fill(waterBlue)
                RoundedRectangle(cornerRadius: 15)
                    .fill(Color.white)
                    .frame(width:320, height: 275)
                    .padding(.bottom, 15)
                VStack {
                    Spacer()
                        HStack {
                            Image(systemName: "drop")
                                .resizable()
                                .scaledToFit()
                                .frame(width:14)
                                .foregroundStyle(Color.white)
                            Text("Water Intake")
                                .font(.headline)
                                .foregroundStyle(Color.white)
                        }
                        .padding(.top, 10)
                    Text("Check out your **water intake trends**")
                    // SUP Fix: Use the updated weekly data in the chart.
                    Chart(updatedWeeklyData) { item in
                        
                        if let safeDate = item.date {
                            BarMark(
                                x: .value("Day", safeDate, unit: .day),
                                y: .value("Value", item.value)
                            )
                            .foregroundStyle(waterBlue)
                        }
                    }
                    .chartYAxis {
                           AxisMarks(position: .leading)
                    }
                    .chartXAxis {
                        AxisMarks(values: .stride(by: .day)) { value in
                            AxisGridLine()
                            AxisTick()
                            AxisValueLabel(format: .dateTime.day().month(.abbreviated))
                        }
                    }
                    .frame(width: 280, height: 250)
                    .padding(25)
                }
            }
            .frame(width:350, height: 350)
        }
    }
        }



#Preview {
    MainTabView()
}
   
