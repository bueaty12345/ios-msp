# 如何添加新文件到Xcode项目

## ⚠️ 重要提示

我已经创建了以下新的Swift文件，但它们还没有添加到Xcode项目中。您需要手动添加它们。

## 📁 需要添加的文件

### 1. 启动和认证模块

```
ExampleMVVM/Presentation/Scenes/
├── Splash/
│   └── SplashViewController.swift          ✅ 已创建
├── Auth/
│   ├── AuthOptionsViewController.swift     ✅ 已创建
│   ├── LoginViewController.swift           ✅ 已创建
│   └── RegisterViewController.swift        ✅ 已创建
└── Main/
    ├── DeviceListViewController.swift      ✅ 已创建
    └── DeviceCardView.swift                ✅ 已创建
```

### 2. 设备控制模块

```
ExampleMVVM/Presentation/Scenes/DeviceControl/
└── DeviceControlViewController.swift       ✅ 已创建
```

### 3. Domain层实体

```
ExampleMVVM/Domain/Entities/
├── User.swift                              ✅ 已创建
├── Device.swift                            ✅ 已创建
├── Pet.swift                               ✅ 已创建
├── CleaningRecord.swift                    ✅ 已创建
└── DeviceSettings.swift                    ✅ 已创建
```

---

## 🔧 添加步骤（方法1：推荐）

### 步骤1: 打开Xcode项目

```bash
cd /Users/koko/Desktop/workspace/ios-msp
open ExampleMVVM.xcodeproj
```

### 步骤2: 添加所有新文件

1. 在Xcode左侧项目导航器中，找到 `ExampleMVVM` 组
2. 右键点击需要添加文件的文件夹（如 `Presentation/Scenes`）
3. 选择 `Add Files to "ExampleMVVM"...`
4. 浏览到相应的文件夹，选中所有新文件
5. **重要**: 确保勾选以下选项：
   - ✅ Copy items if needed
   - ✅ Add to targets: ExampleMVVM
6. 点击 `Add`

### 步骤3: 按模块添加文件

**Domain层实体**:
- 右键点击 `Domain/Entities` 文件夹
- 添加以下文件：
  - User.swift
  - Device.swift
  - Pet.swift
  - CleaningRecord.swift
  - DeviceSettings.swift

**Presentation层 - Splash**:
- 在 `Presentation/Scenes` 下创建 `Splash` 组
- 添加 `SplashViewController.swift`

**Presentation层 - Auth**:
- 在 `Presentation/Scenes` 下创建 `Auth` 组
- 添加：
  - AuthOptionsViewController.swift
  - LoginViewController.swift
  - RegisterViewController.swift

**Presentation层 - Main**:
- 在 `Presentation/Scenes` 下创建 `Main` 组
- 添加：
  - DeviceListViewController.swift
  - DeviceCardView.swift

**Presentation层 - DeviceControl**:
- 在 `Presentation/Scenes` 下创建 `DeviceControl` 组
- 添加：
  - DeviceControlViewController.swift

---

## 🔧 添加步骤（方法2：快速批量添加）

### 使用终端命令（需要Xcode命令行工具）

```bash
# 进入项目目录
cd /Users/koko/Desktop/workspace/ios-msp

# 方法A: 在Xcode中手动添加（推荐）
open ExampleMVVM.xcodeproj

# 然后在Xcode中：
# 1. 选中ExampleMVVM项目
# 2. File -> Add Files to "ExampleMVVM"...
# 3. 导航到以下目录并全选所有.swift文件：
#    - ExampleMVVM/Domain/Entities/
#    - ExampleMVVM/Presentation/Scenes/
```

---

## ✅ 验证文件已添加

添加完成后，在Xcode中：

1. 按 `⌘ + B` 编译项目
2. 检查是否有编译错误
3. 如果看到 "Build Succeeded"，说明文件已成功添加

---

## 🎯 编译测试

添加所有文件后，在终端运行：

```bash
cd /Users/koko/Desktop/workspace/ios-msp

# 编译项目
xcodebuild -project ExampleMVVM.xcodeproj \
  -scheme ExampleMVVM \
  -sdk iphonesimulator \
  -destination 'platform=iOS Simulator,id=ABBC43BC-60AA-4D07-B33B-EA31785D2A3C' \
  build
```

如果看到 `** BUILD SUCCEEDED **`，就可以运行了！

---

## 🚀 运行应用

### 方法1: 在Xcode中运行

1. 选择iPhone模拟器
2. 按 `⌘ + R` 运行
3. 应该看到启动页 → 登录页 → 设备列表页

### 方法2: 使用命令行

```bash
# 启动模拟器并运行
xcrun simctl boot "iPhone 16"
xcodebuild -project ExampleMVVM.xcodeproj \
  -scheme ExampleMVVM \
  -sdk iphonesimulator \
  -destination 'platform=iOS Simulator,name=iPhone 16' \
  run
```

---

## 📱 预期效果

### 启动流程

```
App启动
  ↓
Splash页面 (2秒)
  ↓
未登录 → 登录/注册选择页
  ↓
选择登录
  ↓
输入任意邮箱密码
  ↓
设备列表页（显示2个模拟设备）
  ↓
点击设备卡片
  ↓
设备控制面板
```

### 界面预览

1. **Splash页面**: POPUR logo
2. **登录/注册选择**: 两个大按钮
3. **登录页**: 邮箱+密码输入
4. **设备列表**: 
   - 顶部POPUR logo
   - 左侧宠物管理图标
   - 右侧账户图标
   - 2个设备卡片
   - 添加设备按钮
5. **设备卡片**: 
   - 设备图片
   - 设备名称
   - 垃圾桶状态
   - 清洁状态
   - 操作按钮
6. **控制面板**: 
   - 设备信息
   - 7个功能按钮（2列布局）

---

## 🐛 常见问题

### Q1: 文件添加后找不到？
**A**: 确保在添加时勾选了 `Add to targets: ExampleMVVM`

### Q2: 编译错误 "Cannot find type"？
**A**: 某些文件可能没有添加到项目，重新检查所有文件

### Q3: 运行后闪退？
**A**: 检查AppDelegate.swift是否正确修改，应该显示SplashViewController

### Q4: 设备列表是空的？
**A**: 检查DeviceListViewController中的loadMockData()方法是否正常

---

## 📝 文件清单（检查用）

添加前请确认以下文件都已创建：

**Domain层** (5个文件):
- [ ] User.swift
- [ ] Device.swift
- [ ] Pet.swift
- [ ] CleaningRecord.swift
- [ ] DeviceSettings.swift

**Presentation层** (7个文件):
- [ ] SplashViewController.swift
- [ ] AuthOptionsViewController.swift
- [ ] LoginViewController.swift
- [ ] RegisterViewController.swift
- [ ] DeviceListViewController.swift
- [ ] DeviceCardView.swift
- [ ] DeviceControlViewController.swift

**Application层** (已修改):
- [x] AppDelegate.swift (已更新)

---

**完成这些步骤后，您就可以运行猫砂盆APP了！** 🎉

