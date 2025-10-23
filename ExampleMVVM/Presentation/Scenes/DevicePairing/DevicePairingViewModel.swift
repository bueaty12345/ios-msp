//
//  DevicePairingViewModel.swift
//  ExampleMVVM
//
//  业务逻辑层 - 负责状态管理和业务流程
//

import Foundation
import Combine

// MARK: - Pairing Step

enum PairingStep {
    case searching          // 搜索附近设备
    case success            // 找到设备列表
    case failed             // 未找到设备
    case wifiSelection      // 选择WiFi网络
    case wifiPassword       // 输入WiFi密码
    case connecting         // 连接中
    case deviceAdded        // 设备添加成功
}

// MARK: - Device Model

struct PairingDevice: Identifiable {
    let id: String
    let name: String
    let model: String
    let imageUrl: String?
}

// MARK: - WiFi Network Model

struct WiFiNetwork: Identifiable {
    let id: String
    let ssid: String
    let signalStrength: Int
    let isSecured: Bool
    
    init(ssid: String, signalStrength: Int, isSecured: Bool) {
        self.id = ssid  // 使用ssid作为id
        self.ssid = ssid
        self.signalStrength = signalStrength
        self.isSecured = isSecured
    }
}

// MARK: - View Model

class DevicePairingViewModel: ObservableObject {
    
    // MARK: - Published Properties
    
    @Published var currentStep: PairingStep = .searching
    @Published var foundDevices: [PairingDevice] = []
    @Published var availableNetworks: [WiFiNetwork] = []
    @Published var selectedDevice: PairingDevice?
    @Published var selectedNetwork: WiFiNetwork?
    @Published var wifiPassword: String = ""
    @Published var isLoading: Bool = false
    @Published var errorMessage: String?
    
    // MARK: - Private Properties
    
    private var cancellables = Set<AnyCancellable>()
    private var searchTimer: Timer?
    private var connectTimer: Timer?
    
    // MARK: - Initialization
    
    init() {
        setupBindings()
    }
    
    deinit {
        searchTimer?.invalidate()
        connectTimer?.invalidate()
    }
    
    // MARK: - Setup
    
    private func setupBindings() {
        // 可以在这里添加更多的响应式逻辑
    }
    
    // MARK: - Public Methods
    
    /// 开始搜索设备
    func startSearching() {
        currentStep = .searching
        isLoading = true
        errorMessage = nil
        
        // 模拟搜索过程（2.5秒）
        searchTimer?.invalidate()
        searchTimer = Timer.scheduledTimer(withTimeInterval: 2.5, repeats: false) { [weak self] _ in
            self?.completeSearch()
        }
    }
    
    /// 选择设备
    func selectDevice(_ device: PairingDevice) {
        selectedDevice = device
        loadAvailableNetworks()
        currentStep = .wifiSelection
    }
    
    /// 选择WiFi网络
    func selectNetwork(_ network: WiFiNetwork) {
        selectedNetwork = network
        currentStep = .wifiPassword
    }
    
    /// 连接WiFi
    func connectToWiFi(password: String) {
        guard !password.isEmpty else {
            errorMessage = "Please enter WiFi password"
            return
        }
        
        wifiPassword = password
        currentStep = .connecting
        isLoading = true
        errorMessage = nil
        
        // 模拟连接过程（3秒）
        connectTimer?.invalidate()
        connectTimer = Timer.scheduledTimer(withTimeInterval: 3.0, repeats: false) { [weak self] _ in
            self?.completeConnection()
        }
    }
    
    /// 跳过密码直接连接
    func skipPassword() {
        connectToWiFi(password: "")
    }
    
    /// 取消连接
    func cancelConnection() {
        connectTimer?.invalidate()
        isLoading = false
        currentStep = .wifiPassword
    }
    
    /// 重新搜索
    func retrySearch() {
        foundDevices = []
        selectedDevice = nil
        selectedNetwork = nil
        wifiPassword = ""
        startSearching()
    }
    
    // MARK: - Private Methods
    
    private func completeSearch() {
        isLoading = false
        
        // 80% 成功率
        if Int.random(in: 1...10) <= 8 {
            // 成功找到设备
            foundDevices = generateMockDevices(found: true)
            currentStep = .success
        } else {
            // 未找到设备
            foundDevices = generateMockDevices(found: false)
            currentStep = .failed
        }
    }
    
    private func loadAvailableNetworks() {
        availableNetworks = [
            WiFiNetwork(ssid: "HP1200", signalStrength: 4, isSecured: false),
            WiFiNetwork(ssid: "123456wifi", signalStrength: 3, isSecured: true),
            WiFiNetwork(ssid: "Popur_5.0G", signalStrength: 5, isSecured: true),
            WiFiNetwork(ssid: "Wi-Fi-F325", signalStrength: 2, isSecured: true),
            WiFiNetwork(ssid: "Popur_2.4G", signalStrength: 5, isSecured: true)
        ]
    }
    
    private func completeConnection() {
        isLoading = false
        currentStep = .deviceAdded
    }
    
    private func generateMockDevices(found: Bool) -> [PairingDevice] {
        if found {
            return [
                PairingDevice(id: "s7sls_1", name: "Popur S7 SLS", model: "S7 SLS", imageUrl: nil),
                PairingDevice(id: "x5_1", name: "Popur X5", model: "X5", imageUrl: nil),
                PairingDevice(id: "s7sls_2", name: "Popur S7 SLS", model: "S7 SLS", imageUrl: nil)
            ]
        } else {
            return [
                PairingDevice(id: "s7sls", name: "Popur S7 SLS", model: "S7 SLS", imageUrl: nil),
                PairingDevice(id: "x5", name: "Popur X5", model: "X5", imageUrl: nil)
            ]
        }
    }
}

