import SwiftUI

struct MainTabView: View {
    @State private var moodModel = MoodModel()
    @State private var userWater = WaterModel()
    @State private var userSteps = StepsModel()
    @State private var selectedTab = 0

    var body: some View {

        TabView(selection: $selectedTab) {

            NavigationStack {
                HomeView(
                    moodModel: $moodModel,
                    userWater: $userWater,
                    userSteps: $userSteps,
                    selectedTab: $selectedTab
                )
            }
            .tabItem {
                Label("Home", systemImage: "house.fill")
            }
            .tag(0)
            WaterIntakeView(userWater: $userWater)
                .tabItem {
                    Label("Water", systemImage: "drop.fill")
                }
                .tag(1)
            MoodView(moodModel: $moodModel)
                .tabItem {
                    Label("Mood", systemImage: "face.smiling.fill")
                }
                .tag(2)
            ProgressView(userWater: $userWater)
                .tabItem {
                    Label("Progress", systemImage: "chart.bar.fill")
                }
                .tag(3)
        }
    }
}

#Preview {
MainTabView()
}





