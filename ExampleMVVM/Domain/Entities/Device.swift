//
//  Device.swift
//  ExampleMVVM
//
//  Created on 2025-10-23.
//

import Foundation

// MARK: - Device Entity

struct Device: Identifiable, Equatable {
    let id: String
    var name: String
    let model: DeviceModel
    var firmwareVersion: String
    var connectionStatus: ConnectionStatus
    var rssi: Int? // WiFi 信号强度
    var bluetoothRssi: Int? // 蓝牙信号强度
    var lastOnlineTime: Date
    var pairedAt: Date
    var location: String?
    
    // 设备状态
    var status: DeviceStatus
    var settings: DeviceSettings
    
    // 时区设置
    var timezone: String
    
    // 错误信息
    var lastError: String?
    
    static func == (lhs: Device, rhs: Device) -> Bool {
        return lhs.id == rhs.id
    }
}

// MARK: - Device Model

enum DeviceModel: String, Codable {
    case s7sls = "S7 SLS"
    case s7 = "S7"
    case x5 = "X5"
    
    var displayName: String {
        return self.rawValue
    }
}

// MARK: - Connection Status

enum ConnectionStatus: String, Codable {
    case online = "online"
    case offline = "offline"
    case connecting = "connecting"
    case bluetoothOnly = "bluetooth_only"
    
    var displayText: String {
        switch self {
        case .online:
            return "在线"
        case .offline:
            return "离线"
        case .connecting:
            return "连接中"
        case .bluetoothOnly:
            return "仅蓝牙"
        }
    }
}

// MARK: - Device Status

struct DeviceStatus: Equatable {
    var isOnline: Bool
    var currentState: DeviceState
    var wasteBinLevel: WasteBinLevel
    var litterLevel: LitterLevel
    var errorCode: String?
    var lastCleaningTime: Date?
    var todayCycles: Int
    var lifetimeCycles: Int
    var deodorantRemaining: Int // 除臭剂剩余百分比
    var batteryLevel: Int? // 电池电量（如果有）
    var temperature: Int? // 温度（摄氏度）
    var humidity: Int? // 湿度百分比
}

// MARK: - Device State

enum DeviceState: String, Codable {
    case ready = "ready"
    case doNotDisturb = "do_not_disturb"
    case scheduledCleaning = "scheduled_cleaning"
    case cleaning = "cleaning"
    case cleaningPaused = "cleaning_paused"
    case binFull = "bin_full"
    case hibernating = "hibernating"
    case poweredOff = "powered_off"
    case petUsing = "pet_using"
    case selfChecking = "self_checking"
    case error = "error"
    case pairing = "pairing"
}

// MARK: - Waste Bin Level

enum WasteBinLevel: String, Codable {
    case normal = "normal"
    case halfFull = "half_full"
    case nearlyFull = "nearly_full"
    case full = "full"
    case opened = "opened"
    case notDetected = "not_detected"
    
    var displayText: String {
        switch self {
        case .normal:
            return "Bin normal"
        case .halfFull:
            return "Half empty"
        case .nearlyFull:
            return "Nearly empty"
        case .full:
            return "Bin full"
        case .opened:
            return "Bin opened"
        case .notDetected:
            return "Bin unfound"
        }
    }
    
    var iconColor: String {
        switch self {
        case .normal:
            return "gray"
        case .halfFull:
            return "orange"
        case .nearlyFull, .full, .opened:
            return "purple"
        case .notDetected:
            return "red"
        }
    }
}

// MARK: - Litter Level

enum LitterLevel: String, Codable {
    case sufficient = "sufficient"
    case low = "low"
    case veryLow = "very_low"
    case empty = "empty"
}

// MARK: - Device Extensions

extension Device {
    var isOnline: Bool {
        return connectionStatus == .online || connectionStatus == .bluetoothOnly
    }
    
    var hasError: Bool {
        return lastError != nil && !(lastError?.isEmpty ?? true)
    }
    
    var signalStrength: Int? {
        return rssi ?? bluetoothRssi
    }
    
    var binNeedsAttention: Bool {
        return status.wasteBinLevel == .full || 
               status.wasteBinLevel == .notDetected
    }
    
    var canControl: Bool {
        return isOnline && 
               status.currentState != .petUsing && 
               status.currentState != .selfChecking &&
               !hasError
    }
}
