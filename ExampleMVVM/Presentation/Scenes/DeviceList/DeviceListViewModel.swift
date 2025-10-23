//
//  DeviceListViewModel.swift
//  ExampleMVVM
//
//  Created on 2025-10-23.
//

import Foundation

class DeviceListViewModel {
    
    // MARK: - Properties
    
    private(set) var devices: [Device] = []
    private var isLoading = false
    
    // MARK: - Callbacks
    
    var onDevicesUpdated: (() -> Void)?
    var onError: ((String) -> Void)?
    var onLoadingStateChanged: ((Bool) -> Void)?
    
    // MARK: - Public Methods
    
    func loadDevices() {
        guard !isLoading else { return }
        
        isLoading = true
        onLoadingStateChanged?(true)
        
        // 模拟网络延迟
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) { [weak self] in
            guard let self = self else { return }
            
            // 加载本地模拟数据
            self.devices = MockDeviceData.shared.getDevices()
            
            self.isLoading = false
            self.onLoadingStateChanged?(false)
            self.onDevicesUpdated?()
        }
    }
    
    func refreshDevices() {
        loadDevices()
    }
    
    func retryConnection(for device: Device) {
        // 模拟重新连接
        guard let index = devices.firstIndex(where: { $0.id == device.id }) else {
            return
        }
        
        // 更新设备状态为连接中
        var updatedDevice = device
        updatedDevice.connectionStatus = .connecting
        devices[index] = updatedDevice
        onDevicesUpdated?()
        
        // 模拟连接过程
        DispatchQueue.main.asyncAfter(deadline: .now() + 2.0) { [weak self] in
            guard let self = self else { return }
            guard let currentIndex = self.devices.firstIndex(where: { $0.id == device.id }) else {
                return
            }
            
            // 随机决定连接成功或失败
            let success = Bool.random()
            var reconnectedDevice = self.devices[currentIndex]
            reconnectedDevice.connectionStatus = success ? .online : .offline
            self.devices[currentIndex] = reconnectedDevice
            self.onDevicesUpdated?()
            
            if !success {
                self.onError?("连接设备失败，请重试")
            }
        }
    }
    
    func deleteDevice(_ device: Device) {
        devices.removeAll { $0.id == device.id }
        MockDeviceData.shared.removeDevice(device.id)
        onDevicesUpdated?()
    }
    
    func getDevice(by id: String) -> Device? {
        return devices.first { $0.id == id }
    }
}

// MARK: - Mock Data

class MockDeviceData {
    
    static let shared = MockDeviceData()
    
    private init() {}
    
    private var mockDevices: [Device] = []
    
    func getDevices() -> [Device] {
        if mockDevices.isEmpty {
            mockDevices = createMockDevices()
        }
        return mockDevices
    }
    
    func addDevice(_ device: Device) {
        mockDevices.append(device)
    }
    
    func removeDevice(_ id: String) {
        mockDevices.removeAll { $0.id == id }
    }
    
    func updateDevice(_ device: Device) {
        if let index = mockDevices.firstIndex(where: { $0.id == device.id }) {
            mockDevices[index] = device
        }
    }
    
    private func createMockDevices() -> [Device] {
        let now = Date()
        let calendar = Calendar.current
        
        // 设备1: Popur S7 SLS - 正常在线状态
        let device1Status = DeviceStatus(
            isOnline: true,
            currentState: .ready,
            wasteBinLevel: .nearlyFull,
            litterLevel: .sufficient,
            errorCode: nil,
            lastCleaningTime: calendar.date(byAdding: .hour, value: -2, to: now),
            todayCycles: 7,
            lifetimeCycles: 3578,
            deodorantRemaining: 80,
            batteryLevel: nil,
            temperature: 24,
            humidity: 55
        )
        
        let device1Settings = DeviceSettings(
            autoCleaningEnabled: true,
            autoCleaningDelay: 300,
            cleaningMode: .standard,
            doNotDisturbEnabled: true,
            doNotDisturbStartTime: "23:00",
            doNotDisturbEndTime: "07:00",
            childLockEnabled: false,
            nightLightEnabled: true,
            soundEffectsEnabled: true,
            deodorantEnabled: true,
            autoDeodorantEnabled: true,
            manualDeodorantDuration: 30,
            autoDeodorantInterval: 1800,
            weightSensorEnabled: true,
            autoDetectEnabled: true,
            safetyTimeout: 300,
            notificationSettings: NotificationSettings(
                cleaningCompleted: true,
                binFull: true,
                deviceOffline: true,
                errorOccurred: true,
                petUsageDetected: false
            )
        )
        
        let device1 = Device(
            id: "device_001",
            name: "Popur S7 SLS",
            model: .s7sls,
            firmwareVersion: "2.1.5",
            connectionStatus: .online,
            rssi: -45,
            bluetoothRssi: -60,
            lastOnlineTime: now,
            pairedAt: calendar.date(byAdding: .day, value: -30, to: now) ?? now,
            location: "Living Room",
            status: device1Status,
            settings: device1Settings,
            timezone: TimeZone.current.identifier,
            lastError: nil
        )
        
        // 设备2: Charlie's Popur S7 - 垃圾桶未检测到
        let device2Status = DeviceStatus(
            isOnline: true,
            currentState: .ready,
            wasteBinLevel: .notDetected,
            litterLevel: .low,
            errorCode: nil,
            lastCleaningTime: calendar.date(byAdding: .day, value: -1, to: now),
            todayCycles: 0,
            lifetimeCycles: 12450,
            deodorantRemaining: 45,
            batteryLevel: nil,
            temperature: 25,
            humidity: 58
        )
        
        let device2Settings = DeviceSettings(
            autoCleaningEnabled: true,
            autoCleaningDelay: 180,
            cleaningMode: .deep,
            doNotDisturbEnabled: true,
            doNotDisturbStartTime: "22:00",
            doNotDisturbEndTime: "08:00",
            childLockEnabled: true,
            nightLightEnabled: false,
            soundEffectsEnabled: true,
            deodorantEnabled: true,
            autoDeodorantEnabled: true,
            manualDeodorantDuration: 45,
            autoDeodorantInterval: 3600,
            weightSensorEnabled: true,
            autoDetectEnabled: true,
            safetyTimeout: 600,
            notificationSettings: NotificationSettings(
                cleaningCompleted: true,
                binFull: true,
                deviceOffline: true,
                errorOccurred: true,
                petUsageDetected: true
            )
        )
        
        let device2 = Device(
            id: "device_002",
            name: "Charlie's Popur S7 Self Cleaning Litter Box",
            model: .s7,
            firmwareVersion: "2.1.3",
            connectionStatus: .online,
            rssi: -52,
            bluetoothRssi: -65,
            lastOnlineTime: now,
            pairedAt: calendar.date(byAdding: .day, value: -90, to: now) ?? now,
            location: "Bedroom",
            status: device2Status,
            settings: device2Settings,
            timezone: TimeZone.current.identifier,
            lastError: nil
        )
        
        // 设备3: Popur X5 - 垃圾桶打开状态
        let device3Status = DeviceStatus(
            isOnline: true,
            currentState: .ready,
            wasteBinLevel: .opened,
            litterLevel: .sufficient,
            errorCode: nil,
            lastCleaningTime: calendar.date(byAdding: .hour, value: -4, to: now),
            todayCycles: 5,
            lifetimeCycles: 8920,
            deodorantRemaining: 60,
            batteryLevel: nil,
            temperature: 23,
            humidity: 52
        )
        
        let device3Settings = DeviceSettings(
            autoCleaningEnabled: true,
            autoCleaningDelay: 240,
            cleaningMode: .standard,
            doNotDisturbEnabled: false,
            doNotDisturbStartTime: "23:00",
            doNotDisturbEndTime: "07:00",
            childLockEnabled: false,
            nightLightEnabled: true,
            soundEffectsEnabled: false,
            deodorantEnabled: true,
            autoDeodorantEnabled: false,
            manualDeodorantDuration: 30,
            autoDeodorantInterval: 1800,
            weightSensorEnabled: true,
            autoDetectEnabled: true,
            safetyTimeout: 300,
            notificationSettings: NotificationSettings(
                cleaningCompleted: false,
                binFull: true,
                deviceOffline: true,
                errorOccurred: true,
                petUsageDetected: false
            )
        )
        
        let device3 = Device(
            id: "device_003",
            name: "Popur X5",
            model: .x5,
            firmwareVersion: "1.8.2",
            connectionStatus: .online,
            rssi: -48,
            bluetoothRssi: -58,
            lastOnlineTime: now,
            pairedAt: calendar.date(byAdding: .day, value: -60, to: now) ?? now,
            location: "Bathroom",
            status: device3Status,
            settings: device3Settings,
            timezone: TimeZone.current.identifier,
            lastError: nil
        )
        
        return [device1, device2, device3]
    }
    
    // 创建一个空设备列表的版本（用于演示空状态）
    func createEmptyDeviceList() -> [Device] {
        return []
    }
    
    // 创建包含错误设备的列表
    func createDevicesWithErrors() -> [Device] {
        var devices = createMockDevices()
        
        // 给所有设备添加错误
        for index in devices.indices {
            devices[index].lastError = "3UG5"
            devices[index].status.currentState = .error
            devices[index].status.errorCode = "3UG5"
        }
        
        return devices
    }
    
    // 创建包含离线设备的列表
    func createDevicesWithOfflineStates() -> [Device] {
        var devices = createMockDevices()
        
        // 将所有设备设置为离线
        for index in devices.indices {
            devices[index].connectionStatus = .offline
            devices[index].status.isOnline = false
        }
        
        return devices
    }
    
    // 创建包含配对中设备的列表
    func createDevicesWithPairingState() -> [Device] {
        var devices = createMockDevices()
        
        // 将所有设备设置为配对中
        for index in devices.indices {
            devices[index].status.currentState = .pairing
        }
        
        return devices
    }
}

