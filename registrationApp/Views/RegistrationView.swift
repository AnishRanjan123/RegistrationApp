import SwiftUI

struct RegistrationView: View {
    @StateObject private var viewModel = RegistrationViewModel()
    @Environment(\.dismiss) var dismiss
    
    var body: some View {
        ScrollView {
            VStack(spacing: 20) {
                // Header Image Placeholder (Simulating the iPhone mockup look)
                // Since I don't have the exact header image, I'll use a spacer or text.
                Text("2 / 5") // Step indicator from screenshot
                    .font(.caption)
                    .foregroundColor(.gray)
                    .padding(.top)
                
                Text("Basic Details")
                    .font(.title2)
                    .fontWeight(.bold)
                
                Text("Feel free to fill your details")
                    .font(.subheadline)
                    .foregroundColor(.gray)
                
                VStack(alignment: .leading, spacing: 15) {
                    Group {
                        Text("Full Name")
                            .font(.caption)
                            .foregroundColor(.gray)
                        TextField("Name", text: $viewModel.fullName)
                            .padding()
                            .background(Color(.systemGray6))
                            .cornerRadius(8)
                    }
                    
                    Group {
                        Text("Email ID")
                            .font(.caption)
                            .foregroundColor(.gray)
                        TextField("Email ID", text: $viewModel.email)
                            .padding()
                            .background(Color(.systemGray6))
                            .cornerRadius(8)
                            .keyboardType(.emailAddress)
                            .autocapitalization(.none)
                    }
                    
                    Group {
                        Text("Gender")
                            .font(.caption)
                            .foregroundColor(.gray)
                        HStack(spacing: 10) {
                            ForEach(viewModel.genders, id: \.self) { gender in
                                Button(action: {
                                    viewModel.gender = gender
                                }) {
                                    Text(gender)
                                        .font(.subheadline)
                                        .padding(.vertical, 10)
                                        .padding(.horizontal, 20)
                                        .frame(minWidth: 80)
                                        .background(viewModel.gender == gender ? Color.orange : Color.white)
                                        .foregroundColor(viewModel.gender == gender ? .white : .orange)
                                        .cornerRadius(20)
                                        .overlay(
                                            RoundedRectangle(cornerRadius: 20)
                                                .stroke(Color.orange, lineWidth: 1)
                                        )
                                }
                            }
                        }
                    }
                    
                    Group {
                        Text("Practicing From")
                            .font(.caption)
                            .foregroundColor(.gray)
                        HStack {
                            TextField("Months", text: $viewModel.practicingMonths)
                                .padding()
                                .background(Color(.systemGray6))
                                .cornerRadius(8)
                                .keyboardType(.numberPad)
                            
                            TextField("Years", text: $viewModel.practicingYears)
                                .padding()
                                .background(Color(.systemGray6))
                                .cornerRadius(8)
                                .keyboardType(.numberPad)
                        }
                    }
                }
                .padding(.horizontal)
                
                Spacer().frame(height: 20)
                
                if let error = viewModel.errorMessage {
                    Text(error)
                        .foregroundColor(.red)
                        .font(.caption)
                }
                
                if let success = viewModel.successMessage {
                    Text(success)
                        .foregroundColor(.green)
                        .font(.caption)
                }
                
                if viewModel.isLoading {
                    ProgressView()
                } else {
                    Button(action: {
                        viewModel.register()
                    }) {
                        Image(systemName: "arrow.right")
                            .font(.title2)
                            .foregroundColor(.blue)
                            .padding()
                            .background(Color.white)
                            .clipShape(Circle())
                            .shadow(radius: 2)
                            .overlay(
                                Circle().stroke(Color.gray.opacity(0.3), lineWidth: 1)
                            )
                    }
                }
            }
            .padding()
        }
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    RegistrationView()
}
