import SwiftUI

struct ContentView: View {
    @State private var selectedTab = 0
    var body: some View {
        TabView(selection: $selectedTab) {
            HomeView()
                .tabItem { Label("Home", systemImage: "house.fill") }
                .tag(0)
            PlansView()
                .tabItem { Label("Plans", systemImage: "globe") }
                .tag(1)
            ESIMView()
                .tabItem { Label("eSIM", systemImage: "simcard") }
                .tag(2)
            ProfileView()
                .tabItem { Label("Profile", systemImage: "person.fill") }
                .tag(3)
        }
        .tint(.green)
    }
}

struct HomeView: View {
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 20) {
                    Text("Welcome")
                        .font(.largeTitle.bold())
                        .foregroundColor(.green)
                    Text("Stay connected anywhere")
                        .foregroundColor(.secondary)
                    RoundedRectangle(cornerRadius: 16)
                        .fill(Color.green.opacity(0.15))
                        .frame(height: 120)
                        .overlay(Text("Data usage: 0 GB").foregroundColor(.green))
                }
                .padding()
            }
            .navigationTitle("Firsty")
        }
    }
}

struct PlansView: View {
    let plans = ["1 GB - 7 days", "5 GB - 30 days", "10 GB - 30 days", "Unlimited - 7 days"]
    var body: some View {
        NavigationStack {
            List(plans, id: \.self) { plan in
                HStack {
                    Image(systemName: "checkmark.circle.fill").foregroundColor(.green)
                    Text(plan)
                }
            }
            .navigationTitle("Plans")
        }
    }
}

struct ESIMView: View {
    var body: some View {
        NavigationStack {
            VStack(spacing: 16) {
                Image(systemName: "simcard").font(.system(size: 60)).foregroundColor(.green)
                Text("No eSIM installed").font(.headline)
                Button("Install eSIM") {}
                    .buttonStyle(.borderedProminent)
                    .tint(.green)
            }
            .navigationTitle("eSIM")
        }
    }
}

struct ProfileView: View {
    var body: some View {
        NavigationStack {
            List {
                Section("Account") {
                    Text("Email: user@example.com")
                    Text("Country: —")
                }
                Section("Settings") {
                    Text("Language")
                    Text("Notifications")
                }
            }
            .navigationTitle("Profile")
        }
    }
}