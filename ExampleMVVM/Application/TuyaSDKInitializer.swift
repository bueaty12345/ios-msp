import Foundation

// MARK: - 涂鸦SDK初始化器
public class TuyaSDKInitializer {

    // MARK: - 单例模式
    public static let shared = TuyaSDKInitializer()

    private init() {}

    // MARK: - 初始化状态
    private var isInitialized = false

    // MARK: - Public Methods

    /// 初始化涂鸦SDK
    public func initializeTuyaSDK() {
        #if targetEnvironment(simulator)
            print("⚠️ 涂鸦SDK不支持模拟器环境，跳过实际初始化")
            return
        #else
            print("📱 真机环境，开始初始化涂鸦SDK...")

            // 获取配置
            guard let configuration = getSDKConfiguration() else {
                print("❌ 涂鸦SDK配置获取失败")
                return
            }

            // 初始化SDK
            TuyaSDKManager.shared.initialize(with: configuration)

            // 检查初始化状态
            if checkSDKStatus() {
                print("✅ 涂鸦SDK初始化成功")
                isInitialized = true
            } else {
                print("❌ 涂鸦SDK初始化失败")
            }
        #endif
    }

    /// 检查SDK状态
    public func checkSDKStatus() -> Bool {
        #if targetEnvironment(simulator)
            print("⚠️ 涂鸦SDK不支持模拟器环境，返回模拟状态")
            return false
        #else
            return TuyaSDKManager.shared.isInitialized
        #endif
    }

    /// 获取SDK配置
    public func getSDKConfiguration() -> TuyaSDKConfiguration? {
        #if targetEnvironment(simulator)
            print("⚠️ 涂鸦SDK不支持模拟器环境，返回模拟配置")
            return nil
        #else
            guard let configPath = Bundle.main.path(forResource: "TuyaSDK-Config", ofType: "plist"),
                  let configDict = NSDictionary(contentsOfFile: configPath) else {
                print("❌ 涂鸦SDK配置文件未找到或读取失败")
                return nil
            }

            guard let appKey = configDict["TuyaAppKey"] as? String,
                  let secretKey = configDict["TuyaSecretKey"] as? String else {
                print("❌ 涂鸦SDK配置中缺少必要的密钥信息")
                return nil
            }

            return TuyaSDKConfiguration(appKey: appKey, secretKey: secretKey)
        #endif
    }

    /// 重置SDK
    public func resetSDK() {
        #if targetEnvironment(simulator)
            print("⚠️ 涂鸦SDK不支持模拟器环境，跳过重置")
        #else
            TuyaSDKManager.shared.reset()
            isInitialized = false
            print("🔄 涂鸦SDK已重置")
        #endif
    }
}
