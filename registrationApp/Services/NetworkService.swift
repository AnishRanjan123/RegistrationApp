import Foundation

enum NetworkError: Error {
    case invalidURL
    case requestFailed(Error)
    case decodingFailed(Error)
    case serverError(Int)
    case unknown
}

class NetworkService {
    static let shared = NetworkService()
    
    private let baseURL = "http://199.192.26.248:8000/sap/opu/odata/sap/ZCDS_C_TEST_REGISTER_NEW_CDS"
    
    private init() {}
    
    // MARK: - GET Doctors List
    func fetchDoctors(completion: @escaping (Result<[Doctor], NetworkError>) -> Void) {
        let urlString = "\(baseURL)/ZCDS_C_TEST_REGISTER_NEW"
        guard let url = URL(string: urlString) else {
            completion(.failure(.invalidURL))
            return
        }
        
        var request = URLRequest(url: url)
        request.httpMethod = "GET"
        request.setValue("application/json", forHTTPHeaderField: "Accept")
        
        URLSession.shared.dataTask(with: request) { data, response, error in
            if let error = error {
                completion(.failure(.requestFailed(error)))
                return
            }
            
            guard let data = data else {
                completion(.failure(.unknown))
                return
            }
            
            // Debug print
            if let jsonStr = String(data: data, encoding: .utf8) {
                print("Fetch Response: \(jsonStr)")
            }
            
            do {
                let decodedResponse = try JSONDecoder().decode(ODataResponse<Doctor>.self, from: data)
                completion(.success(decodedResponse.d.results))
            } catch {
                completion(.failure(.decodingFailed(error)))
            }
        }.resume()
    }
    
    // MARK: - GET Doctor Detail
    func fetchDoctorDetails(guid: String, completion: @escaping (Result<Doctor, NetworkError>) -> Void) {
        
        let urlString = "\(baseURL)/ZCDS_C_TEST_REGISTER_NEW(guid'\(guid)')"
        guard let url = URL(string: urlString) else {
            completion(.failure(.invalidURL))
            return
        }
        
        var request = URLRequest(url: url)
        request.httpMethod = "GET"
        request.setValue("application/json", forHTTPHeaderField: "Accept")
        
        URLSession.shared.dataTask(with: request) { data, response, error in
            if let error = error {
                completion(.failure(.requestFailed(error)))
                return
            }
            
            guard let data = data else {
                completion(.failure(.unknown))
                return
            }
            
            do {
                let decodedResponse = try JSONDecoder().decode(ODataSingleResponse<Doctor>.self, from: data)
                completion(.success(decodedResponse.d))
            } catch {
                completion(.failure(.decodingFailed(error)))
            }
        }.resume()
    }
    
    // MARK: - POST Register Doctor
    func registerDoctor(payload: RegistrationPayload, completion: @escaping (Result<Bool, NetworkError>) -> Void) {
        let urlString = "\(baseURL)/ZCDS_C_TEST_REGISTER_NEW"
        guard let url = URL(string: urlString) else {
            completion(.failure(.invalidURL))
            return
        }
        
        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        request.setValue("application/json", forHTTPHeaderField: "Accept")
        request.setValue("X", forHTTPHeaderField: "X-Requested-With")
        
        do {
            let jsonData = try JSONEncoder().encode(payload)
            request.httpBody = jsonData
            
            if let jsonStr = String(data: jsonData, encoding: .utf8) {
                print("Payload: \(jsonStr)")
            }
            
        } catch {
            completion(.failure(.unknown)) // Encoding failed
            return
        }
        
        URLSession.shared.dataTask(with: request) { data, response, error in
            if let error = error {
                completion(.failure(.requestFailed(error)))
                return
            }
            
            if let httpResponse = response as? HTTPURLResponse {
                print("Status Code: \(httpResponse.statusCode)")
                if let data = data, let str = String(data: data, encoding: .utf8) {
                    print("Response: \(str)")
                }
                
                if (200...299).contains(httpResponse.statusCode) {
                    completion(.success(true))
                } else {
                    completion(.failure(.serverError(httpResponse.statusCode)))
                }
            } else {
                completion(.failure(.unknown))
            }
        }.resume()
    }
}
