import SwiftUI

struct DashboardView: View {
    let doctor: Doctor // Passed from List
    // Optionally fetch more details if the list item is incomplete, 
    // but typically we pass the GUID and fetch fresh, or use the object.
    // The requirement says: "Individual Doctors Details can fetched by passing Doctors id GUID"
    // So we should fetch it fresh to demonstrate that capability.
    
    @StateObject private var viewModel = DoctorDetailViewModel()
    
    var body: some View {
        VStack(spacing: 20) {
            if viewModel.isLoading {
                ProgressView("Loading Details...")
            } else if let error = viewModel.errorMessage {
                Text(error).foregroundColor(.red)
            } else if let details = viewModel.doctor {
                // Display Details
                VStack(alignment: .leading, spacing: 10) {
                    DetailRow(label: "Name", value: details.name)
                    DetailRow(label: "Email", value: details.email)
                    DetailRow(label: "Gender", value: details.gender)
                    DetailRow(label: "Practice (Months)", value: details.practice_fm_month)
                    DetailRow(label: "Practice (Years)", value: details.practice_fm_year)
                    // Add other fields available in Doctor model
                }
                .padding()
                .background(Color(.systemBackground))
                .cornerRadius(10)
                .shadow(radius: 2)
            } else {
                Text("Initializing...")
            }
        }
        .padding()
        .navigationTitle(doctor.name ?? "Doctor Details")
        .onAppear {
            // Using the GUID from the passed doctor object to fetch fresh details
            // The GUID property in model is `doctors_id` or `id`?
            // "doctors_id": "..." in List response.
            // URL calls with guid'...'.
            if let guid = doctor.doctors_id { // or id depending on mapping
                // The provided JSON example has "doctors_id" and "id" (URI).
                // We should use the GUID. Let's assume doctors_id contains the GUID or extract it.
                // Example: "doctors_id": "00163c3a..."
                viewModel.loadDoctorDetails(guid: guid)
            } else {
                // Fallback or error
                viewModel.errorMessage = "Missing Doctor GUID"
            }
        }
    }
}

struct DetailRow: View {
    let label: String
    let value: String?
    
    var body: some View {
        HStack {
            Text(label + ":")
                .fontWeight(.bold)
            Spacer()
            Text(value ?? "N/A")
        }
    }
}
