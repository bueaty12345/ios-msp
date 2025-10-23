# 猫砂盆APP架构说明

## ✅ 已完成的工作

### 1. Domain层实体 (Entity)

已创建以下核心实体：

#### 📄 User.swift - 用户实体
```swift
- User: 用户基本信息
- UserRegion: 用户区域（中国/国际）
- UserPreferences: 用户偏好设置
- LoginMethod: 登录方式
- UserValidationError: 用户验证错误
```

#### 📄 Device.swift - 设备实体  
```swift
- Device: S7猫砂盆设备
- DeviceModel: 设备型号
- ConnectionStatus: 连接状态（WiFi/蓝牙）
- SearchStatus: 搜索状态
- BinStatus: 垃圾桶状态（6种）
- CleaningStatus: 清洁状态
- PowerStatus: 电源状态
```

#### 📄 Pet.swift - 宠物实体
```swift
- Pet: 宠物信息
- PetSpecies: 宠物种类
- PetGender: 宠物性别
- HealthRecord: 健康记录
- UsageRecord: 使用记录
```

#### 📄 CleaningRecord.swift - 清洁记录实体
```swift
- CleaningRecord: 清洁记录
- CleaningType: 清洁类型（自动/预约/手动）
- CleaningRecordStatus: 清洁状态
- ActivityEvent: 活动事件
- ActivityEventType: 活动事件类型（8种）
```

#### 📄 DeviceSettings.swift - 设备设置实体
```swift
- DeviceSettings: 设备设置总配置
- CleaningModes: 清洁模式集合（12种模式）
- CleaningSchedule: 清洁预约
- DoNotDisturbRule: 免打扰规则
- Shortcuts: 快捷操作配置（3种按键）
- PanelSettings: 面板设置
- OtherSettings: 其他设置
```

---

## 🎯 数据模型关系图

```
User (用户)
  └── owns → Device[] (设备)
       ├── has → DeviceSettings (设置)
       ├── generates → CleaningRecord[] (清洁记录)
       ├── generates → ActivityEvent[] (活动事件)
       └── monitors → Pet[] (宠物)
            ├── has → HealthRecord[] (健康记录)
            └── has → UsageRecord[] (使用记录)
```

---

## 📊 设备状态流转

### 连接状态
```
空闲 → 搜索中 → 已找到/离线/异常
       ↓
   WiFi连接 + 蓝牙连接
```

### 清洁状态
```
就绪 → 倒计时 → 清洁中 → 完成
  ↓       ↓        ↓
免打扰   暂停   宠物使用中/自检中
```

### 电源状态
```
开机 ⇄ 关机
  ↓
休眠（定时唤醒）
```

---

## 🔧 核心功能模块映射

### 1. 认证模块 (Auth)
**实体**: User, UserRegion, UserValidationError  
**功能**: 注册、登录、密码找回

### 2. 设备列表模块 (Main)
**实体**: Device, ConnectionStatus, BinStatus, CleaningStatus  
**功能**: 设备卡片展示、状态监控、快捷操作

### 3. 设备控制模块 (DeviceControl)
**实体**: Device, DeviceSettings, CleaningModes  
**子模块**:
- Bin控制（垃圾桶）
- Sifter控制（筛板）  
- Stats统计
- Modes模式（12种清洁模式）
- Shortcuts快捷操作
- Panel面板设置
- Switch开关控制

### 4. 活动记录模块 (Activity)
**实体**: ActivityEvent, CleaningRecord  
**功能**: 7天活动日志、清洁历史

### 5. 宠物管理模块 (PetManagement)
**实体**: Pet, HealthRecord, UsageRecord  
**功能**: 档案管理、数据监测、日历提醒

---

## 📱 UI交互流程

### 启动流程
```
App启动
  ↓
启动页（Splash）
  ↓
已登录？
  Yes → 主页（设备列表）
  No  → 登录/注册页
```

### 设备交互流程
```
主页设备卡片
  ↓
点击卡片
  ↓
设备控制面板
  ├→ 功能按钮（Bin/Sifter/Stats等）
  ├→ 活动记录（上拉）
  ├→ 状态刷新（下拉）
  └→ 更多设置（右上角）
```

### 模式配置流程
```
Modes页面
  ↓
选择模式
  ↓
有次级页面？
  Yes → 进入配置页
        ↓
        配置参数
        ↓
        保存
  No  → 直接开关
```

---

## 🗂️ 数据存储策略

### UserDefaults（轻量数据）
- 登录状态
- 用户ID
- 语言设置
- 温度单位

### CoreData（复杂数据）
- 用户信息
- 设备列表
- 设备设置
- 清洁记录
- 活动事件
- 宠物档案

---

## 🎨 关键枚举值

### 垃圾桶状态（6种）
1. Nearly empty（几乎空）
2. Half empty（半空）
3. Almost full（快满）
4. Bin full（已满）
5. Bin opened（打开）
6. Bin unfound（未找到）

### 清洁类型（3种）
1. Automatic（自动）- 蓝色
2. Scheduled（预约）- 绿色
3. Manual（手动）- 橙色

### 活动事件类型（8种）
1. Pet detected（发现宠物）
2. Pet finished（宠物完成）
3. Cleaning started（开始清理）
4. Automatic cleaning completed（自动清理完成）
5. Scheduled cleaning completed（预约清理完成）
6. Manual cleaning completed（手动清理完成）
7. Dumpster full（垃圾桶满）
8. Self-check completed（自检完成）

### 清洁模式（12种）
1. Automatic（自动）
2. Schedule（预约）
3. Do-not-disturb（免打扰）
4. Sentinel（哨兵）
5. Caring（关怀）
6. Linger（逗留）
7. Zoomie（跑酷）
8. No-troll（冷却）
9. Chunky-litter（大颗粒）
10. Soft-stool（软便）
11. Auto-bury（掩埋）
12. Dog-proof（驱赶）

---

## 🔄 下一步开发计划

### Phase 2: Data层 + UseCases
- [ ] 创建Repository接口
- [ ] 实现本地数据存储
- [ ] 创建UseCases（登录、设备控制等）
- [ ] 配置DIContainer

### Phase 3: Presentation层
- [ ] 认证界面（Login/Register）
- [ ] 主页界面（Device List）
- [ ] 设备控制面板
- [ ] 各功能子页面

### Phase 4: 集成测试
- [ ] 数据流测试
- [ ] UI交互测试
- [ ] 边界条件测试

---

## 📝 代码规范

### 命名规范
- **Entity**: 名词，如`User`, `Device`, `Pet`
- **UseCase**: 动词+名词，如`LoginUser`, `FetchDevices`
- **ViewModel**: 名词+ViewModel，如`LoginViewModel`
- **View**: 名词+View/ViewController

### 文件组织
```
Domain/Entities/
  ├── User.swift
  ├── Device.swift
  ├── Pet.swift
  └── ...

Domain/UseCases/
  ├── Auth/
  ├── Device/
  └── Pet/

Presentation/Scenes/
  ├── Auth/
  ├── Main/
  └── DeviceControl/
```

---

## 🎯 关键技术点

### 1. 本地数据模拟
所有涂鸦SDK功能均本地模拟：
- WiFi配网 → 模拟成功/失败
- 蓝牙连接 → 模拟连接状态
- 设备控制 → 本地状态更新
- 数据点(DP) → 本地状态变量

### 2. 状态管理
使用Observable模式：
```swift
class DeviceViewModel {
    @Published var device: Device
    @Published var cleaningStatus: CleaningStatus
}
```

### 3. 依赖注入
通过DIContainer管理：
```swift
class LitterBoxDIContainer {
    lazy var deviceRepository: DeviceRepository
    lazy var userRepository: UserRepository
    lazy var petRepository: PetRepository
}
```

---

**文档版本**: v1.0  
**更新时间**: 2025-10-23  
**状态**: Domain层完成，进入Data层开发

