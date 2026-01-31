
import SwiftUI

struct ContentView: View {
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 25) {
                    
                    // Header Section
                    VStack(alignment: .leading, spacing: 8) {

                        Text("Doctor Registration")
                            .font(.largeTitle)
                            .fontWeight(.bold)
                            .foregroundColor(.primary)
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(.horizontal)
                    .padding(.top, 20)
                    
                    // Action Grid
                    LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 20) {
                        
                        NavigationLink(destination: RegistrationView()) {
                            DashboardCard(
                                title: "Register\nNew Doctor",
                                iconName: "person.badge.plus.fill",
                                color: .blue
                            )
                        }
                        
                        NavigationLink(destination: DoctorListView()) {
                            DashboardCard(
                                title: "View\nDirectory",
                                iconName: "text.book.closed.fill",
                                color: .green
                            )
                        }
                    }
                    .padding(.horizontal)
                    


                    Spacer()
                }
            }
            .background(Color(.systemGroupedBackground)) // Native grouped background color
            .navigationTitle("Home")
            .navigationBarHidden(true) // Hide default nav bar to show custom header
        }
    }
}

// Custom Dashboard Card Component
struct DashboardCard: View {
    let title: String
    let iconName: String
    let color: Color
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            ZStack {
                Circle()
                    .fill(color.opacity(0.1))
                    .frame(width: 40, height: 40)
                Image(systemName: iconName)
                    .font(.system(size: 20))
                    .foregroundColor(color)
            }
            
            Text(title)
                .font(.headline)
                .fontWeight(.bold)
                .foregroundColor(.primary)
                .lineLimit(2)
                .fixedSize(horizontal: false, vertical: true) // Allow multiline
            
            Spacer(minLength: 0)
        }
        .padding()
        .frame(maxWidth: .infinity, alignment: .leading)
        .frame(height: 140)
        .background(Color(.systemBackground))
        .cornerRadius(16)
        .shadow(color: Color.black.opacity(0.05), radius: 5, x: 0, y: 2)
    }
}

#Preview {
    ContentView()
}
