# 📱 iOS版本兼容性说明

## 问题

编译SwiftUI文件时遇到：
```
'StateObject' is only available in iOS 14.0 or newer
```

## 原因

项目设置的最低iOS版本是 **iOS 11.0** 或 **iOS 13.0**，但`@StateObject`是iOS 14.0才引入的新特性。

---

## @StateObject vs @ObservedObject

### @StateObject（iOS 14.0+）✨

```swift
@available(iOS 14.0, *)
struct DevicePairingView: View {
    @StateObject private var viewModel = DevicePairingViewModel()
    // ✅ View拥有ViewModel的生命周期
    // ✅ View重绘时不会重新创建ViewModel
    // ✅ 推荐用于View创建的ViewModel
}
```

**特点：**
- ✅ **生命周期管理**：ViewModel随View创建和销毁
- ✅ **性能更好**：View重绘时不会重新初始化
- ✅ **内存安全**：自动管理引用计数
- ❌ **要求iOS 14+**

### @ObservedObject（iOS 13.0+）🔄

```swift
@available(iOS 13.0, *)
struct DevicePairingView: View {
    @ObservedObject private var viewModel = DevicePairingViewModel()
    // ⚠️ View重绘时可能重新创建ViewModel
    // ⚠️ 需要手动管理生命周期
    // ✅ 兼容iOS 13
}
```

**特点：**
- ✅ **兼容性好**：支持iOS 13+
- ⚠️ **生命周期问题**：View重绘时会重新创建
- ⚠️ **性能稍差**：可能导致不必要的初始化
- ✅ **向后兼容**

---

## 解决方案

### 方案1：使用@ObservedObject（当前使用）✅

```swift
@available(iOS 13.0, *)
struct DevicePairingView: View {
    @ObservedObject private var viewModel = DevicePairingViewModel()
    // ✅ 兼容iOS 13+
    // ⚠️ 性能稍差，但可接受
}
```

**优点：**
- ✅ 支持iOS 13+
- ✅ 代码简单
- ✅ 适合大多数场景

**缺点：**
- ⚠️ View重绘时可能重新创建ViewModel
- ⚠️ 可能导致状态丢失（在特定场景下）

### 方案2：条件编译（推荐生产环境）

```swift
@available(iOS 13.0, *)
struct DevicePairingView: View {
    #if swift(>=5.3) // Swift 5.3+ 支持 @StateObject
    @StateObject private var viewModel = DevicePairingViewModel()
    #else
    @ObservedObject private var viewModel = DevicePairingViewModel()
    #endif
    
    // ✅ 自动选择最佳方案
    // ✅ iOS 14+ 使用 @StateObject
    // ✅ iOS 13 使用 @ObservedObject
}
```

**优点：**
- ✅ 根据系统版本自动选择
- ✅ iOS 14+获得最佳性能
- ✅ iOS 13仍可使用

### 方案3：提高最低版本要求（最佳但可能不可行）

在`Info.plist`或项目设置中：
```xml
<key>MinimumOSVersion</key>
<string>14.0</string>
```

**优点：**
- ✅ 使用最新API
- ✅ 性能最佳
- ✅ 代码最简洁

**缺点：**
- ❌ 放弃iOS 13用户（约10-15%市场）

---

## 项目当前配置

### Deployment Target
```
iOS 11.0 (当前项目设置)
```

### SwiftUI可用版本
- ✅ iOS 13.0+：基础SwiftUI功能
- ✅ iOS 14.0+：@StateObject, @AppStorage等
- ✅ iOS 15.0+：@FocusState, AsyncImage等
- ✅ iOS 16.0+：Charts, Navigation Stack等

---

## @ObservedObject的潜在问题

### 问题示例：

```swift
struct ParentView: View {
    @State private var counter = 0
    
    var body: some View {
        VStack {
            Button("Increment") {
                counter += 1  // ← 触发重绘
            }
            ChildView()  // ← 可能重新创建ViewModel
        }
    }
}

struct ChildView: View {
    @ObservedObject var viewModel = DevicePairingViewModel()
    // ⚠️ 父视图重绘时，这个ViewModel会被重新创建
    // ⚠️ 导致状态丢失
}
```

### 解决方法：

**方法1：从外部传入ViewModel**
```swift
struct ChildView: View {
    @ObservedObject var viewModel: DevicePairingViewModel
    // ✅ ViewModel由父视图管理
}

struct ParentView: View {
    @StateObject private var viewModel = DevicePairingViewModel()
    
    var body: some View {
        ChildView(viewModel: viewModel)
        // ✅ 传递引用，不会重新创建
    }
}
```

**方法2：使用@StateObject（iOS 14+）**
```swift
struct ChildView: View {
    @StateObject var viewModel = DevicePairingViewModel()
    // ✅ 即使父视图重绘，ViewModel也不会重新创建
}
```

---

## 当前项目使用建议

### 1. UIKit项目（主要使用）✅

继续使用`DevicePairingViewController`（UIKit版本）：
```swift
let pairingVC = DevicePairingViewController()
navigationController?.pushViewController(pairingVC, animated: true)
```

**优点：**
- ✅ 无需担心iOS版本
- ✅ 支持iOS 11+
- ✅ 涂鸦SDK完全兼容

### 2. SwiftUI参考（学习用）📚

`SwiftUI/DevicePairingView.swift`作为学习参考：
```swift
// iOS 13+ 可以查看和学习
// 但生产环境建议iOS 14+
```

### 3. 未来迁移（长期计划）🚀

当项目最低版本提升到iOS 14+时：
```swift
// 将 @ObservedObject 改为 @StateObject
@StateObject private var viewModel = DevicePairingViewModel()
```

---

## 版本兼容性检查清单

### iOS 13支持
- ✅ SwiftUI基础组件
- ✅ @ObservedObject
- ✅ @State, @Binding
- ✅ NavigationView, List, Form
- ❌ @StateObject
- ❌ @AppStorage
- ❌ LazyVGrid, LazyHGrid

### iOS 14支持
- ✅ 所有iOS 13功能
- ✅ @StateObject（推荐）
- ✅ @AppStorage
- ✅ LazyVGrid, LazyHGrid
- ✅ ProgressView样式
- ❌ @FocusState

### iOS 15支持
- ✅ 所有iOS 14功能
- ✅ @FocusState
- ✅ AsyncImage
- ✅ .task修饰符
- ✅ .refreshable
- ❌ Charts

---

## 测试建议

### 当前配置（@ObservedObject）

**测试场景：**
1. ✅ 打开配网页面
2. ✅ 搜索设备
3. ✅ 选择设备
4. ✅ 输入WiFi密码
5. ✅ 连接成功

**注意事项：**
- ⚠️ 如果父视图频繁刷新，可能影响配网流程
- ⚠️ 建议在独立的NavigationController中使用

### 如果使用@StateObject（iOS 14+）

**优势：**
- ✅ 状态完全稳定
- ✅ 性能更好
- ✅ 无需担心重新创建

---

## 总结

| 特性 | @StateObject | @ObservedObject | 建议 |
|------|-------------|----------------|------|
| 最低版本 | iOS 14.0 | iOS 13.0 | iOS 13兼容性重要时用@ObservedObject |
| 生命周期 | View管理 | 手动管理 | @StateObject更安全 |
| 性能 | 优秀 | 良好 | @StateObject更好 |
| 推荐度 | ⭐⭐⭐⭐⭐ | ⭐⭐⭐⭐ | 新项目用@StateObject |

**当前项目：**
✅ 使用`@ObservedObject`以兼容iOS 13  
✅ UIKit版本为主，SwiftUI为辅  
🚀 未来可升级到iOS 14+使用`@StateObject`

