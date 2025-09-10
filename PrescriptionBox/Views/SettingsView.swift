import SwiftUI

struct SettingsView: View {
    @AppStorage("username") private var username: String = ""

    var body: some View {
        NavigationStack {
            Form {
                Section("User Settings") {
                    TextField("Username", text: $username)
                }

                Section("API Configuration") {
                    Text("API settings will go here")
                        .foregroundColor(.secondary)
                }
                
                Section("App Settings") {
                    Text("App preferences will go here")
                        .foregroundColor(.secondary)
                }
                
                Section("About") {
                    HStack {
                        Text("Version")
                        Spacer()
                        Text("1.0.0")
                            .foregroundColor(.secondary)
                    }
                }
            }
            .navigationTitle("Settings")
        }
    }
}