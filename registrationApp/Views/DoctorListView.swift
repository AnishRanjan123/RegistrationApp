import SwiftUI

struct DoctorListView: View {
    @StateObject private var viewModel = DoctorListViewModel()
    
    var body: some View {
        List(viewModel.doctors) { doctor in
            NavigationLink(destination: DashboardView(doctor: doctor)) {
                VStack(alignment: .leading) {
                    Text(doctor.name ?? "Unknown Name")
                        .font(.headline)
                    Text(doctor.email ?? "No Email")
                        .font(.subheadline)
                        .foregroundColor(.gray)
                }
            }
        }
        .navigationTitle("Doctors List")
        .onAppear {
            viewModel.loadDoctors()
        }
        .overlay(
            Group {
                if viewModel.isLoading {
                    ProgressView("Loading...")
                } else if let error = viewModel.errorMessage {
                    Text(error)
                        .foregroundColor(.red)
                } else if viewModel.doctors.isEmpty && !viewModel.isLoading {
                     Text("No doctors found")
                        .foregroundColor(.gray)
                }
            }
        )
    }
}

#Preview {
    DoctorListView()
}
