//
//  ContentView.swift
//  Loop
//
//
//

import SwiftUI

struct HomeView: View {
    @Binding var moodModel: MoodModel
    @Binding var userWater: WaterModel
    @Binding var userSteps: StepsModel
    @Binding var selectedTab: Int

    let userName = "David Bowie"
    let waterBlue = Color(red: 0.66, green: 0.79, blue: 0.97)
    let stepsPink = Color(red: 1.00, green: 0.63, blue: 0.66)

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {

            //Rainbow loop title
            Text("loop")
                .font(.system(size: 34, weight: .bold))
                .foregroundStyle(
                    LinearGradient(
                        colors: [.red, .orange, .yellow, .green, .blue, .purple],
                        startPoint: .leading,
                        endPoint: .trailing
                    )
                )
                .frame(maxWidth: .infinity)
                .padding(.top, 5)

            //Greeting message and profile picture
            HStack {
                //Greeting message
                VStack(alignment: .leading, spacing: 6) {
                    Text("Good Morning!")
                        .font(.title2)
                    Text(userName)
                        .font(.title3)
                        .fontWeight(.bold)
                }
                .padding(.leading, 10)

                Spacer()

                //Profile picture
                Image(systemName: "person.circle.fill")
                    .font(.system(size: 35))
                    .foregroundStyle(.gray)
            }
            .padding(.top, 12)
            .padding(.bottom, 70)
            
            //Todays progress text
            VStack(alignment: .leading, spacing: 6) {
                Text("Today's Progress Peak")
                    .font(.title3)
                    .fontWeight(.bold)
                    .padding(.leading, 10)
                Text("Quick glance at how you're doing!")
                    .font(.subheadline)
                    .padding(.leading, 10)
                // Progress boxes
                    HStack(spacing: 10) {
                        Button {
                            selectedTab = 1
                        } label: {
                            ZStack(alignment: .topLeading) {
                                RoundedRectangle(cornerRadius: 15)
                                    .fill(waterBlue)
                                
                                VStack(alignment: .leading) {
                                    HStack {
                                        Image(systemName: "drop.fill")
                                        Text("Water")
                                            .fontWeight(.semibold)
                                        Spacer()
                                        Image(systemName: "chevron.right")
                                    }
                                    
                                    ZStack(){
                                        if (userWater.litreCount == 0) {
                                            Circle()
                                                .stroke(Color.blue, style: StrokeStyle(lineWidth: 14, lineCap: .round))
                                        } else {
                                            Circle()
                                                .trim(from: (
                                                    (Double(userWater.litreCount) / Double(userWater.target)) + 0.05
                                                ), to: 0.95)
                                                .stroke(Color.blue, style: StrokeStyle(lineWidth: 14, lineCap: .round))
                                                .rotationEffect(.degrees(-90))
                                        }
                                        Circle()
                                            .trim(from: 0, to: (
                                                Double(userWater.litreCount) / Double(userWater.target)
                                            ))
                                            .stroke(Color.white, style: StrokeStyle(lineWidth: 14, lineCap: .round))
                                            .rotationEffect(.degrees(-90))
                                        VStack {
                                            Text(String(format: "%.1f", Double(userWater.litreCount) * 0.001))
                                                .font(.title)
                                                .fontWeight(.bold)
                                            Text("Litres")
                                                .font(.caption)
                                        }
                                    }
                                    .padding(10)
                                    
                                    Spacer()
                                }
                                .foregroundStyle(.white)
                                .padding()
                            }
                        }
                        .frame(maxWidth: .infinity, maxHeight: .infinity)

                            ZStack(alignment: .topLeading) {
                                RoundedRectangle(cornerRadius: 15)
                                    .fill(stepsPink)
                                VStack(alignment: .leading) {
                                    HStack {
                                        Image(systemName: "figure.walk")
                                        Text("Steps")
                                            .fontWeight(.semibold)
                                        Spacer()
                                        Image(systemName: "chevron.right")
                                    }
                                    ZStack(){
                                        if (userSteps.stepCount == 0) {
                                            Circle()
                                                .stroke(Color.red, style: StrokeStyle(lineWidth: 14, lineCap: .round))
                                        } else {
                                            Circle()
                                                .trim(from: (
                                                    (Double(userSteps.stepCount) / Double(userSteps.target)) + 0.05
                                                ), to: 0.95)
                                                .stroke(Color.red, style: StrokeStyle(lineWidth: 14, lineCap: .round))
                                                .rotationEffect(.degrees(-90))
                                        }
                                        Circle()
                                            .trim(from: 0, to: (
                                                Double(userSteps.stepCount) / Double(userSteps.target)
                                            ))
                                            .stroke(Color.white, style: StrokeStyle(lineWidth: 14, lineCap: .round))
                                            .rotationEffect(.degrees(-90))

                                        VStack {
                                            Text(String(userSteps.stepCount))
                                                .font(.title)
                                                .fontWeight(.bold)
                                            Text("Steps")
                                                .font(.caption)
                                        }
                                    }
                                    .padding(10)

                                    Spacer()

                                }
                                .foregroundStyle(.white)
                                .padding()
                            }
                        .frame(maxWidth: .infinity, maxHeight: .infinity)
                }
                .frame(height: 220)
                .padding(.top, 12)
                .padding(.horizontal, 20);
                Button {
                    selectedTab = 2
                } label: {
                    HStack(alignment: .top) {

                        // Left Side
                        VStack(alignment: .leading) {
                            HStack {
                                Image(systemName: "face.smiling")
                                Text("Mood").bold()
                                Spacer()
                            }
                            Text("Lately, you've been feeling")
                                .font(.caption)
                            Text(moodModel.selectedMood?.moodName ?? "Neutral")
                                .font(.system(size: 40).bold())
                                .foregroundStyle(.brown)
                            Spacer()
                            Text("Wanna learn more?")
                                .font(.caption)
                        }

                        // Right Side
                        VStack(alignment: .leading, spacing: 10){
                            Spacer()
                            HStack {
                                    Spacer()
                                    Image(systemName: "chevron.right")
                                }
                            Text(moodModel.selectedMood?.emoji ?? "😐")
                                .font(.system(size: 80))
                            Text("Weekly Insights")
                                .font(.caption)
                                .foregroundStyle(.black)
                                .padding(.horizontal, 12)
                                .padding(.vertical, 6)
                                .background(.white)
                                .clipShape(Capsule())
                        }
                        .frame(width: 120)
                    }
                    .foregroundStyle(.white)
                    .padding()
                    .frame(maxWidth: .infinity)
                    .frame(height: 190)
                    .background(Color(red: 1.0, green: 0.70, blue: 0.16))
                    .clipShape(RoundedRectangle(cornerRadius: 15))
                }
                .frame(maxWidth: .infinity)
                .frame(height: 160)
                .foregroundStyle(.white)
                .padding()
                .frame(maxWidth: .infinity)
                .frame(height: 190)
                .background(Color(red: 1.0, green: 0.70, blue: 0.16))
                .clipShape(RoundedRectangle(cornerRadius: 15))
                .padding(.horizontal, 20)
                .padding(.top, 10)
            }
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)
        .safeAreaInset(edge: .bottom) {}
    }
}
