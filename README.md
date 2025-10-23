# iOS Clean Architecture MVVM + Tuya SDK

[![Swift Version](https://img.shields.io/badge/Swift-5.0-orange.svg)](https://swift.org)
[![Platform](https://img.shields.io/badge/Platform-iOS%2013.0+-blue.svg)](https://developer.apple.com/ios/)
[![License](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)

一个基于 **Clean Architecture** 和 **MVVM** 设计模式的现代化 iOS 应用，集成了涂鸦智能家居 SDK。

## 🌟 项目特色

### 架构设计
- **Clean Architecture** - 分层架构，职责明确
- **MVVM** - 视图与业务逻辑分离
- **依赖注入** - 松耦合设计
- **单元测试友好** - 高可测试性

### 技术栈
- **Swift 5.0+** - 现代化 Swift 开发
- **Combine** - 响应式编程框架
- **CoreData** - 本地数据持久化
- **Tuist** - 项目管理和依赖管理
- **Tuya SDK** - 智能家居设备集成

### 功能模块
- 🎬 **电影搜索** - TMDB API 集成
- 🏠 **智能家居** - 涂鸦设备管理
- 💾 **数据缓存** - 本地存储优化
- 🔍 **搜索历史** - 用户体验提升

## 📱 应用截图

*应用界面预览*

## 🚀 快速开始

### 前置要求
- Xcode 15.0+
- iOS 13.0+
- Swift 5.0+
- CocoaPods (推荐) 2

### 安装步骤

1. **克隆项目**
```bash
git clone https://github.com/your-username/ios-clean-architecture-mvvm.git
cd ios-clean-architecture-mvvm
```

2. **安装依赖**
```bash
pod install
```

3. **配置涂鸦SDK**
   - 在涂鸦开发者平台创建应用
   - 获取 App Key 和 Secret Key
   - 更新 `ExampleMVVM/Resources/TuyaSDK-Config.plist`

4. **构建运行**
   - 打开 `ExampleMVVM.xcworkspace`
   - 选择目标设备运行

## 🏗️ 项目结构

```
iOS-Clean-Architecture-MVVM/
├── ExampleMVVM/                    # 主应用目标
│   ├── Application/                # 应用层
│   │   ├── AppDelegate.swift       # 应用代理
│   │   ├── AppFlowCoordinator.swift # 应用流程协调器
│   │   └── DIContainer/            # 依赖注入容器
│   ├── Domain/                     # 领域层
│   │   ├── Entities/               # 实体模型
│   │   ├── Interfaces/             # 接口定义
│   │   └── UseCases/               # 用例实现
│   ├── Data/                       # 数据层
│   │   ├── Network/                # 网络服务
│   │   ├── PersistentStorages/     # 本地存储
│   │   └── Repositories/           # 仓库实现
│   ├── Presentation/               # 表现层
│   │   ├── MoviesScene/            # 电影模块
│   │   ├── Utils/                  # 工具类
│   │   └── Behaviors/              # 行为定义
│   ├── Infrastructure/             # 基础设施层
│   └── Resources/                  # 资源文件
├── docs/                           # 文档
├── scripts/                        # 脚本文件
└── README.md
```

## 📚 架构说明

### Clean Architecture 分层

1. **Entities** - 企业级业务规则
2. **Use Cases** - 应用级业务规则
3. **Interface Adapters** - 控制器、视图模型等
4. **Frameworks & Drivers** - 外部框架、数据库等

### 数据流向
```
UI → ViewModel → UseCase → Repository → Network/Local Storage
     ↑           ↓           ↑           ↓
   View ←   ViewModel ←   UseCase ←   Entity
```

## 🔧 开发指南

### 添加新功能
1. 在 `Domain` 层定义用例和实体
2. 在 `Data` 层实现仓库接口
3. 在 `Presentation` 层创建视图和视图模型
4. 在 `Application` 层配置依赖注入

### 单元测试
```swift
// 示例测试用例
class MoviesUseCaseTests: XCTestCase {
    func testFetchMovies() {
        // 测试电影获取用例
    }
}
```

### 涂鸦SDK集成
```swift
// 初始化SDK
TuyaSDKInitializer.shared.initializeTuyaSDK()

// 获取设备列表
let devices = TuyaDeviceService.shared.getDeviceList()

// 控制设备
TuyaDeviceService.shared.controlDevice(deviceId: "device_id", command: ["switch": true])
```

## 🔐 配置说明

### 涂鸦开发者平台配置
1. 访问 [涂鸦开发者平台](https://platform.tuya.com)
2. 创建 iOS 应用
3. 配置 Bundle ID: `com.cleanarchitecture.examplemvvm`
4. 下载专属 SDK 文件到 `ExampleMVVM/ios_core_sdk/`

### API配置
- 电影数据来源：The Movie Database (TMDB) API
- 智能家居：涂鸦智能家居平台

## 📖 相关文档

- [Clean Architecture](https://blog.cleancoder.com/uncle-bob/2012/08/13/the-clean-architecture.html)
- [MVVM Pattern](https://www.objc.io/issues/13-architecture/mvvm/)
- [涂鸦SDK文档](https://developer.tuya.com)
- [Tuist文档](https://tuist.io)

## 🤝 贡献指南

欢迎提交 Issue 和 Pull Request！

### 开发流程
1. Fork 项目
2. 创建功能分支 (`git checkout -b feature/amazing-feature`)
3. 提交更改 (`git commit -m 'Add amazing feature'`)
4. 推送分支 (`git push origin feature/amazing-feature`)
5. 打开 Pull Request

## 📄 许可证

本项目采用 MIT 许可证 - 查看 [LICENSE](LICENSE) 文件了解详情

## 👨‍💻 作者

**ys** - *项目开发者*

## 🙏 致谢

- **Uncle Bob** - Clean Architecture 理念
- **涂鸦团队** - 优秀的智能家居SDK
- **开源社区** - 宝贵的经验和资源

---

⭐ 如果这个项目对你有帮助，请给个 Star 支持一下！

最后更新时间：2025年10月21日