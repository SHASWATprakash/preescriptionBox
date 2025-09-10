import SwiftUI

struct HomeView: View {
    @AppStorage("username") private var username: String = "User"

    var body: some View {
        NavigationStack {
            VStack {
                Text("Welcome, \(username)!")
                    .font(.title)
                    .padding()
                
                Spacer()
            }
            .navigationTitle("Home")
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    NavigationLink(destination: SettingsView()) {
                        Image(systemName: "gear")
                    }
                }
            }
        }
    }
}
