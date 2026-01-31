import Foundation
import SwiftUI
import Combine

class DoctorDetailViewModel: ObservableObject {
    @Published var doctor: Doctor?
    @Published var isLoading: Bool = false
    @Published var errorMessage: String?
    
    func loadDoctorDetails(guid: String) {
        isLoading = true
        errorMessage = nil
        
        NetworkService.shared.fetchDoctorDetails(guid: guid) { [weak self] result in
            DispatchQueue.main.async {
                self?.isLoading = false
                switch result {
                case .success(let doctor):
                    self?.doctor = doctor
                case .failure(let error):
                    self?.errorMessage = "Failed to load details: \(error.localizedDescription)"
                }
            }
        }
    }
}
