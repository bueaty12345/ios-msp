import Foundation
import Combine

// MARK: - 涂鸦设备列表ViewModel
public class TuyaDevicesViewModel: ObservableObject {
    
    // MARK: - Published Properties
    @Published public var devices: [TuyaDevice] = []
    @Published public var isLoading: Bool = false
    @Published public var errorMessage: String?
    @Published public var selectedDevice: TuyaDevice?
    
    // MARK: - Properties
    private let deviceService: TuyaDeviceServiceProtocol
    private var cancellables = Set<AnyCancellable>()
    
    // MARK: - Initialization
    public init(deviceService: TuyaDeviceServiceProtocol = TuyaDeviceService()) {
        self.deviceService = deviceService
    }
    
    // MARK: - Public Methods
    public func loadDevices() {
        isLoading = true
        errorMessage = nil
        
        deviceService.getDeviceList()
            .receive(on: DispatchQueue.main)
            .sink(
                receiveCompletion: { [weak self] completion in
                    self?.isLoading = false
                    if case .failure(let error) = completion {
                        self?.errorMessage = error.localizedDescription
                    }
                },
                receiveValue: { [weak self] devices in
                    self?.devices = devices
                }
            )
            .store(in: &cancellables)
    }
    
    public func refreshDevices() {
        loadDevices()
    }
    
    public func selectDevice(_ device: TuyaDevice) {
        selectedDevice = device
    }
}

// MARK: - 涂鸦设备控制ViewModel
public class TuyaDeviceControlViewModel: ObservableObject {
    
    // MARK: - Published Properties
    @Published public var device: TuyaDevice?
    @Published public var controlResult: Bool = false
    @Published public var isLoading: Bool = false
    @Published public var errorMessage: String?
    
    // MARK: - Properties
    private let deviceService: TuyaDeviceServiceProtocol
    private var cancellables = Set<AnyCancellable>()
    
    // MARK: - Initialization
    public init(deviceService: TuyaDeviceServiceProtocol = TuyaDeviceService()) {
        self.deviceService = deviceService
    }
    
    // MARK: - Public Methods
    public func setDevice(_ device: TuyaDevice) {
        self.device = device
    }
    
    public func controlDevice(command: [String: Any]) {
        guard let device = device else {
            errorMessage = "设备未选择"
            return
        }
        
        isLoading = true
        errorMessage = nil
        
        deviceService.controlDevice(deviceId: device.deviceId, command: command)
            .receive(on: DispatchQueue.main)
            .sink(
                receiveCompletion: { [weak self] completion in
                    self?.isLoading = false
                    if case .failure(let error) = completion {
                        self?.errorMessage = error.localizedDescription
                    }
                },
                receiveValue: { [weak self] result in
                    self?.controlResult = result
                }
            )
            .store(in: &cancellables)
    }
    
    public func getDeviceStatus() {
        guard let device = device else {
            errorMessage = "设备未选择"
            return
        }
        
        isLoading = true
        errorMessage = nil
        
        deviceService.getDeviceStatus(deviceId: device.deviceId)
            .receive(on: DispatchQueue.main)
            .sink(
                receiveCompletion: { [weak self] completion in
                    self?.isLoading = false
                    if case .failure(let error) = completion {
                        self?.errorMessage = error.localizedDescription
                    }
                },
                receiveValue: { [weak self] status in
                    // 处理设备状态
                    print("设备状态: \(status)")
                }
            )
            .store(in: &cancellables)
    }
}