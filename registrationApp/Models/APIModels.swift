import Foundation

// MARK: - API Models

struct Doctor: Decodable, Identifiable {
    let doctors_id: String?
    
    // Computed property for Identifiable
    var id: String { doctors_id ?? UUID().uuidString }
    
    let name: String?
    let email: String?
    let gender: String?
    let practice_fm_month: String?
    let practice_fm_year: String?
    let __metadata: Metadata?
    
    struct Metadata: Decodable {
        let uri: String?
    }
    
    private struct AnyKey: CodingKey {
        var stringValue: String
        init?(stringValue: String) { self.stringValue = stringValue }
        var intValue: Int?
        init?(intValue: Int) { return nil }
    }
    
    enum CodingKeys: String, CodingKey {
        case doctors_id
        case Doctors_id
        case DoctorsId
        case id, Id, ID, Guid, GUID // Alternative keys
        case name, Name
        case email, Email
        case gender, Gender
        case practice_fm_month
        case practice_fm_year
        case __metadata
    }
    
    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        
        // --- Name & Details Decoding ---
        self.name = try container.decodeIfPresent(String.self, forKey: .name)
                 ?? container.decodeIfPresent(String.self, forKey: .Name)
        
        self.email = try container.decodeIfPresent(String.self, forKey: .email)
                  ?? container.decodeIfPresent(String.self, forKey: .Email)
        
        self.gender = try container.decodeIfPresent(String.self, forKey: .gender)
                  ?? container.decodeIfPresent(String.self, forKey: .Gender)
        
        self.practice_fm_month = try container.decodeIfPresent(String.self, forKey: .practice_fm_month)
        self.practice_fm_year = try container.decodeIfPresent(String.self, forKey: .practice_fm_year)
        
        self.__metadata = try container.decodeIfPresent(Metadata.self, forKey: .__metadata)

        var foundId: String? = nil
   
        let keysToTry: [CodingKeys] = [.doctors_id, .Doctors_id, .DoctorsId, .id, .Id, .ID, .Guid, .GUID]
        for key in keysToTry {
             if let val = try? container.decodeIfPresent(String.self, forKey: key) {
                 foundId = val
                 break
             }
        }
        
        if foundId == nil, let uri = self.__metadata?.uri {
             // Extract from guid'...'
             if let startRange = uri.range(of: "guid'") {
                 let after = uri[startRange.upperBound...]
                 if let endRange = after.firstIndex(of: "'") {
                      foundId = String(after[..<endRange])
                 }
             }
        }
        
        self.doctors_id = foundId
        
        if foundId == nil {
            let debugContainer = try decoder.container(keyedBy: AnyKey.self)
            print("DEBUG: Failed to decode Doctor ID. Keys available in JSON: \(debugContainer.allKeys.map { $0.stringValue })")
        }
    }
}
    
    struct RegistrationPayload: Codable {
        let Name: String
        let NameUpper: String
        let PhoneNo: String
        let WhatsappNo: String
        let CountryCode: String
        let Email: String
        let Gender: String
        let Age: String
        let AgeUnit: String
        
        init(Name: String, NameUpper: String, PhoneNo: String, WhatsappNo: String, CountryCode: String, Email: String, Gender: String, Age: String, AgeUnit: String) {
            self.Name = Name
            self.NameUpper = NameUpper
            self.PhoneNo = PhoneNo
            self.WhatsappNo = WhatsappNo
            self.CountryCode = CountryCode
            self.Email = Email
            self.Gender = Gender
            self.Age = Age
            self.AgeUnit = AgeUnit
        }
    }
    
    // OData Wrapper
    struct ODataResponse<T: Decodable>: Decodable {
        let d: ODataData<T>
    }
    
    struct ODataData<T: Decodable>: Decodable {
        let results: [T]
    }
    
    struct ODataSingleResponse<T: Decodable>: Decodable {
        let d: T
    }

