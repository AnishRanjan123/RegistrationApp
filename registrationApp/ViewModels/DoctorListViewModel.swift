import Foundation
import SwiftUI
import Combine

class DoctorListViewModel: ObservableObject {
    @Published var doctors: [Doctor] = []
    @Published var isLoading: Bool = false
    @Published var errorMessage: String?
    
    func loadDoctors() {
        isLoading = true
        errorMessage = nil
        
        NetworkService.shared.fetchDoctors { [weak self] result in
            DispatchQueue.main.async {
                self?.isLoading = false
                switch result {
                case .success(let doctors):
                    self?.doctors = doctors
                case .failure(let error):
                    self?.errorMessage = "Failed to load doctors: \(error.localizedDescription)"
                }
            }
        }
    }
}
