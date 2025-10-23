import Foundation
#if !targetEnvironment(simulator)
import ThingSmartHomeKit
#endif

// MARK: - 涂鸦SDK配置
public struct TuyaSDKConfiguration {
    public let appKey: String
    public let secretKey: String

    public init(appKey: String, secretKey: String) {
        self.appKey = appKey
        self.secretKey = secretKey
    }
}

// MARK: - 涂鸦SDK管理器
public class TuyaSDKManager {

    // MARK: - 单例模式
    public static let shared = TuyaSDKManager()

    private init() {}

    // MARK: - 初始化状态
    private var _isInitialized = false

    // MARK: - Public Methods

    /// 初始化SDK
    public func initialize(with configuration: TuyaSDKConfiguration) {
        #if targetEnvironment(simulator)
        print("⚠️ 涂鸦SDK不支持模拟器环境，跳过初始化")
        _isInitialized = false
        #else
        let sdkConfig = ThingSDKConfig()
        sdkConfig.appKey = configuration.appKey
        sdkConfig.secretKey = configuration.secretKey

        ThingSmartSDK.sharedInstance().start(with: sdkConfig)
        _isInitialized = true

        print("🚀 涂鸦SDK初始化完成")
        print("📱 App Key: \(configuration.appKey.prefix(10))...")
        print("🔑 Secret Key: \(configuration.secretKey.prefix(10))...")
        #endif
    }

    /// 检查初始化状态
    public var isInitialized: Bool {
        #if targetEnvironment(simulator)
        return false
        #else
        return _isInitialized && ThingSmartSDK.sharedInstance().isInitialized
        #endif
    }

    /// 重置SDK
    public func reset() {
        #if targetEnvironment(simulator)
        print("⚠️ 涂鸦SDK不支持模拟器环境，跳过重置")
        _isInitialized = false
        #else
        ThingSmartSDK.sharedInstance().stop()
        _isInitialized = false
        #endif
    }
}

// MARK: - 涂鸦SDK错误类型
public enum TuyaSDKError: Error, LocalizedError {
    case notInitialized
    case invalidConfiguration
    case networkError(String)
    case authenticationFailed(String)

    public var errorDescription: String? {
        switch self {
        case .notInitialized:
            return "涂鸦SDK未初始化"
        case .invalidConfiguration:
            return "涂鸦SDK配置无效"
        case .networkError(let message):
            return "网络错误: \(message)"
        case .authenticationFailed(let message):
            return "认证失败: \(message)"
        }
    }
}
