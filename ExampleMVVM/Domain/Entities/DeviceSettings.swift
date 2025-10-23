//
//  DeviceSettings.swift
//  ExampleMVVM
//
//  Created on 2025-10-23.
//

import Foundation

// MARK: - Device Settings

struct DeviceSettings: Codable, Equatable {
    // 自动清理设置
    var autoCleaningEnabled: Bool
    var autoCleaningDelay: Int // 秒
    var cleaningMode: CleaningMode
    
    // 勿扰模式
    var doNotDisturbEnabled: Bool
    var doNotDisturbStartTime: String // HH:mm
    var doNotDisturbEndTime: String // HH:mm
    
    // 安全设置
    var childLockEnabled: Bool
    var nightLightEnabled: Bool
    var soundEffectsEnabled: Bool
    
    // 除臭设置
    var deodorantEnabled: Bool
    var autoDeodorantEnabled: Bool
    var manualDeodorantDuration: Int // 秒
    var autoDeodorantInterval: Int // 秒
    
    // 传感器设置
    var weightSensorEnabled: Bool
    var autoDetectEnabled: Bool
    var safetyTimeout: Int // 秒
    
    // 通知设置
    var notificationSettings: NotificationSettings
}

// MARK: - Cleaning Mode

enum CleaningMode: String, Codable {
    case standard = "standard"
    case deep = "deep"
    case quick = "quick"
    case custom = "custom"
    
    var displayName: String {
        switch self {
        case .standard:
            return "标准模式"
        case .deep:
            return "深度清理"
        case .quick:
            return "快速清理"
        case .custom:
            return "自定义"
        }
    }
}

// MARK: - Notification Settings

struct NotificationSettings: Codable, Equatable {
    var cleaningCompleted: Bool
    var binFull: Bool
    var deviceOffline: Bool
    var errorOccurred: Bool
    var petUsageDetected: Bool
}
