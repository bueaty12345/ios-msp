import Foundation

// MARK: - User Entity
struct User: Equatable, Identifiable {
    let id: String
    var email: String?
    var phoneNumber: String?
    var password: String // 实际应用中应加密存储
    var region: UserRegion
    var createdAt: Date
    var lastLoginAt: Date?
    
    // 用户偏好设置
    var preferences: UserPreferences
    
    init(
        id: String = UUID().uuidString,
        email: String? = nil,
        phoneNumber: String? = nil,
        password: String,
        region: UserRegion,
        createdAt: Date = Date(),
        lastLoginAt: Date? = nil,
        preferences: UserPreferences = UserPreferences()
    ) {
        self.id = id
        self.email = email
        self.phoneNumber = phoneNumber
        self.password = password
        self.region = region
        self.createdAt = createdAt
        self.lastLoginAt = lastLoginAt
        self.preferences = preferences
    }
}

// MARK: - User Region
enum UserRegion: String, Codable {
    case china = "CN"          // 中国大陆
    case international = "INTL" // 国际区域
    
    var requiresPhone: Bool {
        return self == .china
    }
    
    var requiresEmail: Bool {
        return self == .international
    }
}

// MARK: - User Preferences
struct UserPreferences: Codable, Equatable {
    var language: String = "en"
    var temperatureUnit: TemperatureUnit = .celsius
    var notificationsEnabled: Bool = true
    var soundEnabled: Bool = true
    
    enum TemperatureUnit: String, Codable {
        case celsius = "C"
        case fahrenheit = "F"
    }
}

// MARK: - Login Method
enum LoginMethod {
    case password(String)
    case verificationCode(String)
}

// MARK: - Validation Errors
enum UserValidationError: Error, LocalizedError {
    case invalidEmail
    case invalidPhoneNumber
    case invalidPassword
    case passwordMismatch
    case verificationCodeExpired
    case verificationCodeInvalid
    
    var errorDescription: String? {
        switch self {
        case .invalidEmail:
            return "无效邮箱地址，请重新输入"
        case .invalidPhoneNumber:
            return "无效手机号，请重新输入"
        case .invalidPassword:
            return "密码必须包含字母、数字和符号，且不少于8位"
        case .passwordMismatch:
            return "密码不匹配，请重新输入"
        case .verificationCodeExpired:
            return "验证码已过期，请重新获取"
        case .verificationCodeInvalid:
            return "验证码错误，请重新获取"
        }
    }
}

