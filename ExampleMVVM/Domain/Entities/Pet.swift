import Foundation

// MARK: - Pet Entity
struct Pet: Equatable, Identifiable {
    let id: String
    var name: String
    var species: PetSpecies
    var breed: String?
    var gender: PetGender
    var birthDate: Date?
    var weight: Double? // kg
    var photoURL: String?
    var ownerId: String
    
    // 健康数据
    var healthRecords: [HealthRecord]
    
    // 使用记录
    var usageRecords: [UsageRecord]
    
    // 创建时间
    var createdAt: Date
    var updatedAt: Date
    
    init(
        id: String = UUID().uuidString,
        name: String,
        species: PetSpecies = .cat,
        breed: String? = nil,
        gender: PetGender,
        birthDate: Date? = nil,
        weight: Double? = nil,
        photoURL: String? = nil,
        ownerId: String,
        healthRecords: [HealthRecord] = [],
        usageRecords: [UsageRecord] = [],
        createdAt: Date = Date(),
        updatedAt: Date = Date()
    ) {
        self.id = id
        self.name = name
        self.species = species
        self.breed = breed
        self.gender = gender
        self.birthDate = birthDate
        self.weight = weight
        self.photoURL = photoURL
        self.ownerId = ownerId
        self.healthRecords = healthRecords
        self.usageRecords = usageRecords
        self.createdAt = createdAt
        self.updatedAt = updatedAt
    }
}

// MARK: - Pet Species
enum PetSpecies: String, Codable {
    case cat = "Cat"
    case dog = "Dog"
    case other = "Other"
}

// MARK: - Pet Gender
enum PetGender: String, Codable {
    case male = "Male"
    case female = "Female"
    case unknown = "Unknown"
}

// MARK: - Health Record
struct HealthRecord: Equatable, Identifiable {
    let id: String
    var date: Date
    var type: HealthRecordType
    var value: String
    var notes: String?
    
    init(
        id: String = UUID().uuidString,
        date: Date = Date(),
        type: HealthRecordType,
        value: String,
        notes: String? = nil
    ) {
        self.id = id
        self.date = date
        self.type = type
        self.value = value
        self.notes = notes
    }
}

// MARK: - Health Record Type
enum HealthRecordType: String, Codable {
    case weight = "Weight"
    case vaccination = "Vaccination"
    case checkup = "Checkup"
    case medication = "Medication"
    case other = "Other"
}

// MARK: - Usage Record
struct UsageRecord: Equatable, Identifiable {
    let id: String
    var timestamp: Date
    var duration: TimeInterval? // 如厕时长（秒）
    var weightChange: Double? // 体重变化（kg）
    var notes: String?
    
    init(
        id: String = UUID().uuidString,
        timestamp: Date = Date(),
        duration: TimeInterval? = nil,
        weightChange: Double? = nil,
        notes: String? = nil
    ) {
        self.id = id
        self.timestamp = timestamp
        self.duration = duration
        self.weightChange = weightChange
        self.notes = notes
    }
}

// MARK: - Pet Extensions
extension Pet {
    var age: Int? {
        guard let birthDate = birthDate else { return nil }
        let calendar = Calendar.current
        let ageComponents = calendar.dateComponents([.year], from: birthDate, to: Date())
        return ageComponents.year
    }
    
    var ageText: String {
        guard let age = age else { return "Unknown" }
        return age == 1 ? "1 year old" : "\(age) years old"
    }
    
    var latestWeight: Double? {
        return usageRecords
            .compactMap { $0.weightChange }
            .last
    }
}

