//
//  WaterIntakeView.swift
//  Loop
//
//
//

import SwiftUI


struct WaterIntakeView: View {
    @Binding var userWater: WaterModel
    @State private var inputNumber: Int = 0
    @State private var showingIntakeSheet = false
    let waterBlue = Color(red: 0.66, green: 0.79, blue: 0.97)
    var body: some View {
        ZStack {
            waterBlue
                .ignoresSafeArea()
            Button(action: {
            }) {
                Image(systemName: "xmark")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 20)
                    .foregroundStyle(Color.white)
            }
            .position(x:360,y:0)
            
            VStack {
                
                ZStack{
                    Circle()
                        .fill(Color.white)
                        .frame(width:100)
                    Image(systemName: "drop")
                        .resizable()
                        .scaledToFit()
                        .frame(width:35)
                        .foregroundStyle(waterBlue)
                }
                Text("Log your **Water Intake**")
                    .font(.title2)
                    .foregroundStyle(Color.white)
                    .padding(.leading, 10)
                Spacer().frame(height:20)
                
                Text(String(userWater.litreCount)+"ml")
                    .font(.title)
                    .foregroundStyle(Color.white)
                    .fontWeight(.bold)
                    .padding(.leading, 10)
                if (userWater.litreCount >= userWater.target) {
                    Text("Target reached!")
                        .italic()
                        .foregroundStyle(Color.blue)
                } else {
                    Text(String(userWater.target - userWater.litreCount)+"ml to go!")
                        .italic()
                        .foregroundStyle(Color.blue)
                }
                Spacer().frame(height:30)
                
                
                ZStack(alignment: .bottom) {
                    RoundedRectangle(cornerRadius: 4).stroke(Color.white, lineWidth: 10)
                        .frame(width: 300, height: 400)
                    if (userWater.litreCount >= userWater.target) {
                        RoundedRectangle(cornerRadius: 4).fill(Color.blue).padding(.bottom, 15)
                            .frame(width: 270, height: 385)
                    } else {
                        RoundedRectangle(cornerRadius: 4).fill(Color.blue).padding(.bottom, 15)
                            .frame(width: 270, height: (385 * (Double(userWater.litreCount)/Double(userWater.target))))
                    }
                }

                Spacer().frame(height:30)
                
                Button("Add Water"){
                    showingIntakeSheet = true
                }
                .buttonStyle(.borderedProminent)
                .buttonBorderShape(.roundedRectangle(radius: 20))
                
                
                
            }
            .padding()
        }
        .sheet(isPresented: $showingIntakeSheet) {
            AddWaterSheet(userWater: $userWater)
                .presentationDetents([.height(280)])
        }
    }
}

struct AddWaterSheet: View {
    @Environment(\.dismiss) private var dismiss
    @Binding var userWater: WaterModel
    @State private var enteredIntake = ""
    @FocusState private var intakeNumpadIsFocused: Bool
    
    var body: some View {
        NavigationStack {
            VStack(spacing: 20) {

                TextField("intake in ml", text:$enteredIntake)
                    .keyboardType(.numberPad)
                    .textFieldStyle(.roundedBorder)
                    .focused($intakeNumpadIsFocused)
                    .padding(.horizontal)
                
                Button("Add Water") {
                    if let intake = Int(enteredIntake) {
                        userWater.litreCount += intake
                    }
                    dismiss()
                }
                .font(.title2)
                .fontWeight(.bold)
                .buttonStyle(.borderedProminent)
            }
            .padding()
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        dismiss()
                    } label: {
                        Image(systemName: "xmark")
                    }
                }
            }
            .onAppear {
                DispatchQueue.main.asyncAfter(deadline: .now() + 0.3) {
                    intakeNumpadIsFocused = true
                }
            }
        }
    }
}

