import Foundation

// MARK: - Cleaning Record
struct CleaningRecord: Equatable, Identifiable {
    let id: String
    var deviceId: String
    var startTime: Date
    var endTime: Date?
    var type: CleaningType
    var status: CleaningRecordStatus
    var progress: Double // 0.0 - 1.0
    var errorCode: String?
    
    init(
        id: String = UUID().uuidString,
        deviceId: String,
        startTime: Date = Date(),
        endTime: Date? = nil,
        type: CleaningType,
        status: CleaningRecordStatus = .inProgress,
        progress: Double = 0.0,
        errorCode: String? = nil
    ) {
        self.id = id
        self.deviceId = deviceId
        self.startTime = startTime
        self.endTime = endTime
        self.type = type
        self.status = status
        self.progress = progress
        self.errorCode = errorCode
    }
}

// MARK: - Cleaning Type
enum CleaningType: String, Codable {
    case automatic = "Automatic"
    case scheduled = "Scheduled"
    case manual = "Manual"
    
    var iconName: String {
        switch self {
        case .automatic:
            return "arrow.clockwise.circle.fill"
        case .scheduled:
            return "calendar.circle.fill"
        case .manual:
            return "hand.tap.fill"
        }
    }
    
    var color: String {
        switch self {
        case .automatic:
            return "blue"
        case .scheduled:
            return "green"
        case .manual:
            return "orange"
        }
    }
}

// MARK: - Cleaning Record Status
enum CleaningRecordStatus: String, Codable {
    case inProgress = "In Progress"
    case completed = "Completed"
    case paused = "Paused"
    case failed = "Failed"
    case cancelled = "Cancelled"
}

// MARK: - Activity Event
struct ActivityEvent: Equatable, Identifiable {
    let id: String
    var timestamp: Date
    var type: ActivityEventType
    var deviceId: String
    var details: String?
    
    init(
        id: String = UUID().uuidString,
        timestamp: Date = Date(),
        type: ActivityEventType,
        deviceId: String,
        details: String? = nil
    ) {
        self.id = id
        self.timestamp = timestamp
        self.type = type
        self.deviceId = deviceId
        self.details = details
    }
}

// MARK: - Activity Event Type
enum ActivityEventType: String, Codable {
    case petDetected = "Pet detected"
    case petFinished = "Pet finished the business"
    case cleaningStarted = "Cleaning started"
    case automaticCleaningCompleted = "Automatic cleaning completed"
    case scheduledCleaningCompleted = "Scheduled cleaning completed"
    case manualCleaningCompleted = "Manual cleaning completed"
    case dumpsterFull = "Dumpster full"
    case selfCheckCompleted = "Self-check completed"
    
    var iconName: String {
        switch self {
        case .petDetected, .petFinished:
            return "pawprint.fill"
        case .cleaningStarted:
            return "play.circle.fill"
        case .automaticCleaningCompleted, .scheduledCleaningCompleted, .manualCleaningCompleted:
            return "checkmark.circle.fill"
        case .dumpsterFull:
            return "trash.fill"
        case .selfCheckCompleted:
            return "checkmark.seal.fill"
        }
    }
    
    var displayText: String {
        return self.rawValue
    }
}

// MARK: - Extensions
extension CleaningRecord {
    var duration: TimeInterval? {
        guard let endTime = endTime else { return nil }
        return endTime.timeIntervalSince(startTime)
    }
    
    var durationText: String {
        guard let duration = duration else { return "In progress" }
        let minutes = Int(duration / 60)
        let seconds = Int(duration.truncatingRemainder(dividingBy: 60))
        return String(format: "%d:%02d", minutes, seconds)
    }
}

