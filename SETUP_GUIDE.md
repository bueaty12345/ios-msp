# iOS MVVM 项目设置指南

## 📋 目录
1. [系统要求](#系统要求)
2. [快速开始](#快速开始)
3. [详细步骤](#详细步骤)
4. [常见问题](#常见问题)
5. [涂鸦SDK配置](#涂鸦sdk配置)

---

## 系统要求

- **macOS**: 12.0 或更高版本
- **Xcode**: 15.0 或更高版本
- **iOS**: 13.0 或更高版本
- **CocoaPods**: 1.10.0 或更高版本
- **Ruby**: 2.6 或更高版本（macOS 自带）

---

## 快速开始

### 方法一：使用自动化脚本（推荐）

```bash
# 1. 进入项目目录
cd /Users/koko/Desktop/workspace/ios-msp

# 2. 运行设置脚本
./setup.sh

# 3. 打开工作空间
open ExampleMVVM.xcworkspace
```

### 方法二：手动安装

```bash
# 1. 安装 CocoaPods（如果未安装）
sudo gem install cocoapods

# 2. 安装项目依赖
pod install

# 3. 打开工作空间
open ExampleMVVM.xcworkspace
```

---

## 详细步骤

### 步骤 1: 安装 CocoaPods

CocoaPods 是 iOS 项目的依赖管理工具。

#### 检查是否已安装
```bash
pod --version
```

#### 如果未安装，选择以下方法之一：

**方法 A: 使用 gem（推荐）**
```bash
sudo gem install cocoapods
```

**方法 B: 使用 Homebrew**
```bash
brew install cocoapods
```

**方法 C: 用户级安装（无需 sudo）**
```bash
gem install cocoapods --user-install

# 添加到 PATH（将以下内容添加到 ~/.zshrc 或 ~/.bash_profile）
export PATH=$HOME/.gem/ruby/2.6.0/bin:$PATH

# 重新加载配置
source ~/.zshrc  # 或 source ~/.bash_profile
```

### 步骤 2: 安装项目依赖

```bash
# 进入项目根目录
cd /Users/koko/Desktop/workspace/ios-msp

# 安装依赖
pod install

# 如果遇到问题，尝试更新仓库
pod install --repo-update
```

**预期输出：**
```
Analyzing dependencies
Downloading dependencies
Installing Alamofire (5.x.x)
Installing ThingSmartHomeKit (6.7.0)
Installing ThingSmartCryption (5.0.0)
...
Generating Pods project
Integrating client project

✅ Pod installation complete!
```

### 步骤 3: 配置 Xcode 项目

#### 3.1 打开工作空间
```bash
open ExampleMVVM.xcworkspace
```

⚠️ **重要**: 必须打开 `.xcworkspace` 文件，**不要**打开 `.xcodeproj` 文件！

#### 3.2 配置签名

1. 在 Xcode 中选择项目 `ExampleMVVM`
2. 选择目标 `ExampleMVVM`
3. 进入 `Signing & Capabilities` 标签
4. 勾选 `Automatically manage signing`
5. 选择你的开发团队（Team）
6. 如需要，修改 Bundle Identifier

#### 3.3 选择构建目标

- **真机**：涂鸦 SDK 需要在真机上运行
- **模拟器**：只能运行不依赖涂鸦 SDK 的功能

### 步骤 4: 配置涂鸦 SDK

#### 4.1 获取 App Key 和 Secret Key

1. 访问 [涂鸦开发者平台](https://platform.tuya.com)
2. 登录或注册账号
3. 创建新应用（App）
4. 选择 "智能家居" 类型
5. 填写应用信息
6. 获取 `App Key` 和 `Secret Key`

#### 4.2 配置密钥

编辑文件：`ExampleMVVM/Resources/TuyaSDK-Config.plist`

```xml
<key>TuyaAppKey</key>
<string>你的_APP_KEY</string>

<key>TuyaSecretKey</key>
<string>你的_SECRET_KEY</string>
```

#### 4.3 下载专属 SDK

1. 在涂鸦开发者平台，进入你的应用
2. 下载 iOS SDK 包（包含 `ThingSmartCryption`）
3. 解压后，将 SDK 文件放到项目中：
   ```
   ExampleMVVM/ios_core_sdk/
   ```

**注意**: 项目已包含 SDK 文件，通常不需要重新下载。

### 步骤 5: 构建并运行

1. 连接 iOS 设备（必须使用真机）
2. 在 Xcode 顶部选择你的设备
3. 点击运行按钮（⌘R）或 `Product > Run`

---

## 常见问题

### Q1: `pod: command not found`

**解决方案**：
```bash
# 安装 CocoaPods
sudo gem install cocoapods

# 或使用 Homebrew
brew install cocoapods
```

### Q2: Pod 安装速度很慢

**解决方案**：
```bash
# 使用国内镜像源
pod install --verbose --repo-update
```

### Q3: 签名错误

**解决方案**：
1. 在 Xcode 中选择 `Signing & Capabilities`
2. 选择正确的开发团队
3. 确保设备已在 Apple 开发者账号中注册

### Q4: 涂鸦 SDK 初始化失败

**检查清单**：
- [ ] 是否在真机上运行？（模拟器不支持）
- [ ] App Key 和 Secret Key 是否正确？
- [ ] 网络连接是否正常？
- [ ] Bundle ID 是否与涂鸦平台配置一致？

### Q5: 找不到某些框架

**解决方案**：
```bash
# 清理并重新安装
rm -rf Pods Podfile.lock
pod install
```

### Q6: 编译错误 "Module not found"

**解决方案**：
1. 确保打开的是 `.xcworkspace` 而不是 `.xcodeproj`
2. 清理构建文件夹：`Product > Clean Build Folder` (⇧⌘K)
3. 重新构建项目

### Q7: Xcode 版本不兼容

**解决方案**：
```bash
# 更新 CocoaPods
sudo gem update cocoapods

# 重新安装依赖
pod install --repo-update
```

---

## 涂鸦SDK配置

### 支持的功能

- 🏠 智能家居设备管理
- 🔌 设备控制
- 📱 用户账号管理
- 🔐 OAuth 认证

### 最低要求

- iOS 13.0+
- 真机设备（模拟器不支持）
- 有效的网络连接
- 涂鸦开发者账号

### 调试模式

在 `TuyaSDK-Config.plist` 中：

```xml
<key>TuyaDebugMode</key>
<true/>
```

设置为 `true` 可以在控制台查看详细日志。

### 架构支持

项目配置已排除模拟器 arm64 架构：

```ruby
config.build_settings["EXCLUDED_ARCHS[sdk=iphonesimulator*]"] = "arm64"
```

---

## 项目结构

```
ios-msp/
├── ExampleMVVM/              # 主应用
│   ├── Application/          # 应用层
│   ├── Domain/               # 领域层
│   ├── Data/                 # 数据层
│   ├── Presentation/         # 表现层
│   ├── Infrastructure/       # 基础设施
│   ├── Resources/            # 资源文件
│   └── ios_core_sdk/         # 涂鸦专属 SDK
├── ExampleMVVMTests/         # 单元测试
├── ExampleMVVMUITests/       # UI 测试
├── Podfile                   # 依赖配置
└── setup.sh                  # 自动化设置脚本
```

---

## 额外资源

- [涂鸦 iOS SDK 文档](https://developer.tuya.com/cn/docs/app-development/iossdkoverview)
- [Clean Architecture](https://blog.cleancoder.com/uncle-bob/2012/08/13/the-clean-architecture.html)
- [MVVM 模式](https://www.objc.io/issues/13-architecture/mvvm/)
- [CocoaPods 官方文档](https://guides.cocoapods.org/)

---

## 技术支持

如遇到问题：

1. 查看本文档的 [常见问题](#常见问题) 部分
2. 检查 Xcode 控制台的错误信息
3. 查阅涂鸦开发者文档
4. 联系项目维护者

---

**最后更新**: 2025年10月23日

