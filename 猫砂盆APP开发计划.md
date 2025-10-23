# 猫砂盆APP开发计划

## 📋 项目概述

基于Clean Architecture + MVVM架构开发Popur S7猫砂盆控制APP

### 技术栈
- **架构**: Clean Architecture + MVVM
- **语言**: Swift 5.0+
- **最低版本**: iOS 13.0+
- **SDK集成**: 涂鸦智能家居SDK
- **数据**: 本地模拟（不对接外部接口）

---

## 🏗️ 项目架构

```
LitterBoxApp/
├── Domain/                      # 领域层
│   ├── Entities/               # 实体
│   │   ├── User.swift          # 用户
│   │   ├── Device.swift        # 设备（S7猫砂盆）
│   │   ├── Pet.swift           # 宠物
│   │   ├── CleaningRecord.swift # 清洁记录
│   │   └── DeviceStatus.swift  # 设备状态
│   ├── UseCases/               # 用例
│   │   ├── Auth/               # 认证相关
│   │   ├── Device/             # 设备相关
│   │   ├── Pet/                # 宠物相关
│   │   └── Settings/           # 设置相关
│   └── Interfaces/             # 接口定义
│       └── Repositories/
├── Data/                        # 数据层
│   ├── Repositories/           # 仓库实现
│   └── PersistentStorages/     # 本地存储
│       ├── UserDefaults/       # 简单数据
│       └── CoreData/           # 复杂数据
├── Presentation/                # 表现层
│   ├── Scenes/
│   │   ├── Auth/               # 登录注册
│   │   ├── Main/               # 首页
│   │   ├── DeviceControl/      # 设备控制
│   │   ├── PetManagement/      # 宠物管理
│   │   └── Settings/           # 设置
│   └── Common/                 # 通用组件
└── Application/                 # 应用层
    └── DIContainer/            # 依赖注入
```

---

## 📱 功能模块划分

### 1. 认证模块 (Auth)
- ✅ 注册（邮箱/手机号）
- ✅ 登录（密码/验证码）
- ✅ 密码找回
- ✅ 登录状态保持

### 2. 首页模块 (Main)
- ✅ 设备卡片列表
- ✅ 设备状态展示
- ✅ 快捷操作入口
- ✅ 添加设备入口

### 3. 配网模块 (Pairing)
- ✅ WiFi配网（涂鸦SDK）
- ✅ 蓝牙配对
- ✅ 故障排查

### 4. 设备控制模块 (DeviceControl)
- ✅ 控制面板
- ✅ Bin（垃圾桶）
- ✅ Sifter（筛板）
- ✅ Stats（统计）
- ✅ Modes（模式）
- ✅ Shortcut（快捷操作）
- ✅ Panel（控制面板）
- ✅ Switch（开关）

### 5. 宠物管理模块 (PetManagement)
- ✅ 宠物档案
- ✅ 数据监测
- ✅ 日历提醒

### 6. 账户管理模块 (AccountSettings)
- ✅ 个人信息
- ✅ 系统设置
- ✅ 帮助支持

---

## 🎯 开发阶段

### Phase 1: 基础架构 (当前)
- [x] 项目结构规划
- [ ] Domain层实体定义
- [ ] 本地存储配置
- [ ] DIContainer配置

### Phase 2: 核心功能
- [ ] 认证模块
- [ ] 首页模块
- [ ] 设备控制基础

### Phase 3: 高级功能
- [ ] 配网流程
- [ ] 模式设置
- [ ] 宠物管理

### Phase 4: 完善优化
- [ ] UI/UX优化
- [ ] 动效实现
- [ ] 数据统计

---

## 📊 数据模型

### 设备状态
```swift
- deviceId: String
- deviceName: String
- deviceType: String (S7)
- wifiStatus: ConnectionStatus
- bluetoothStatus: ConnectionStatus
- binStatus: BinStatus
- cleaningStatus: CleaningStatus
- cleaningCount: Int
```

### 清洁模式
```swift
- Automatic (自动)
- Schedule (预约)
- DoNotDisturb (免打扰)
- Sentinel (哨兵)
- Caring (关怀)
- Linger (逗留)
- Zoomie (跑酷)
- NoTroll (冷却)
- ChunkyLitter (大颗粒)
- SoftStool (软便)
- AutoBury (掩埋)
- DogProof (驱赶)
```

---

## 🎨 UI组件复用

### 通用组件
- `DeviceCardView` - 设备卡片
- `StatusIndicator` - 状态指示器
- `ActionButton` - 操作按钮
- `ProgressBar` - 进度条
- `SettingRow` - 设置行
- `TimePickerView` - 时间选择器

### 样式规范
- 主色调: 参考Popur品牌色
- 字体: SF Pro (系统默认)
- 圆角: 12pt
- 间距: 16pt标准间距

---

## 🔧 本地数据模拟

### UserDefaults存储
- 用户登录状态
- 用户偏好设置
- 设备快捷配置

### CoreData存储
- 设备信息
- 清洁记录
- 宠物档案
- 活动日志

---

## 📝 开发注意事项

1. **架构一致性**: 严格遵循Clean Architecture分层
2. **MVVM模式**: ViewModel处理业务逻辑，View只负责展示
3. **依赖注入**: 通过DIContainer管理依赖
4. **本地模拟**: 所有数据在本地生成，不调用真实API
5. **涂鸦SDK**: 仅做接口预留，实际功能本地模拟

---

## 🚀 快速开始

```bash
# 1. 查看项目结构
open ExampleMVVM.xcodeproj

# 2. 运行项目
# 选择iOS模拟器，⌘R运行

# 3. 开始开发
# 从Domain层开始，定义实体和用例
```

---

**项目开始时间**: 2025年10月23日  
**预计完成时间**: 分阶段交付  
**当前状态**: Phase 1 进行中

