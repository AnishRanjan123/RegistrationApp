import Foundation
import SwiftUI
import Combine

class RegistrationViewModel: ObservableObject {
    @Published var fullName: String = ""
    @Published var email: String = ""
    @Published var gender: String = ""
    @Published var practicingMonths: String = ""
    @Published var practicingYears: String = ""
    
    @Published var isLoading: Bool = false
    @Published var errorMessage: String?
    @Published var successMessage: String?
    
    // Dropdown options
    let genders = ["Male", "Female", "Others"]
    
    func register() {
        guard validate() else { return }
        
        isLoading = true
        errorMessage = nil
        successMessage = nil
        
        let payload = RegistrationPayload(
            Name: fullName.trimmingCharacters(in: .whitespacesAndNewlines),
            NameUpper: fullName.trimmingCharacters(in: .whitespacesAndNewlines).uppercased(),
            PhoneNo: "1234567890",
            WhatsappNo: "1234567890",
            CountryCode: "IN",
            Email: email.trimmingCharacters(in: .whitespacesAndNewlines),
            Gender: gender == "Male" ? "M" : (gender == "Female" ? "F" : "O"),
            Age: practicingYears,
            AgeUnit: "Y"
        )
        
        NetworkService.shared.registerDoctor(payload: payload) { [weak self] result in
            DispatchQueue.main.async {
                self?.isLoading = false
                switch result {
                case .success(_):
                    self?.successMessage = "Registration Successful!"
                    self?.clearForm()
                case .failure(let error):
                    self?.errorMessage = "Registration Failed: \(error.localizedDescription)"
                }
            }
        }
    }
    
    private func validate() -> Bool {
        if fullName.isEmpty {
            errorMessage = "Please enter Full Name"
            return false
        }
        if email.isEmpty {
            errorMessage = "Please enter Email ID"
            return false
        }
      
        return true
    }
    
    private func clearForm() {
        fullName = ""
        email = ""
        practicingMonths = ""
        practicingYears = ""
        gender = ""
    }
}
