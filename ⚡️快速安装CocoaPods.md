# ⚡️ 快速安装 CocoaPods

## 方法 1：使用 gem（推荐，最快）

在终端运行：

```bash
sudo gem install cocoapods
```

输入您的 Mac 密码，然后等待安装完成（约 2-3 分钟）。

---

## 方法 2：不使用 sudo（如果方法1不行）

```bash
gem install --user-install cocoapods
export PATH=$HOME/.gem/ruby/2.6.0/bin:$PATH
```

然后将 export 那行添加到 `~/.zshrc` 文件末尾：

```bash
echo 'export PATH=$HOME/.gem/ruby/2.6.0/bin:$PATH' >> ~/.zshrc
source ~/.zshrc
```

---

## 安装后立即运行

```bash
# 1. 进入项目目录
cd /Users/koko/Desktop/workspace/ios-msp

# 2. 更新 CocoaPods 仓库（首次使用，可能需要10-15分钟）
pod repo update

# 3. 安装项目依赖
pod install

# 4. 打开工作区（重要！）
open ExampleMVVM.xcworkspace
```

---

## ✅ 验证安装成功

运行：
```bash
pod --version
```

应该看到类似：`1.15.2` 的版本号

---

## ⚠️ 重要提示

1. **必须使用 .xcworkspace 文件打开项目**
   - 安装 CocoaPods 后，不要再用 `.xcodeproj`
   - 始终使用 `ExampleMVVM.xcworkspace`

2. **首次 pod install 需要较长时间**
   - 下载 Tuya SDK（约 100MB）
   - 下载其他依赖（Alamofire、RxSwift 等）
   - 总共可能需要 5-10 分钟

3. **网络要求**
   - 需要稳定的网络连接
   - 如果在国内，可能需要代理

---

## 🚀 安装完成后

1. **打开 Xcode 工作区**
   ```bash
   open ExampleMVVM.xcworkspace
   ```

2. **连接 iPhone 真机**

3. **选择真机作为运行目标**

4. **运行项目** (⌘+R)

5. **首次运行需要信任开发者**
   - iPhone 设置 > 通用 > VPN与设备管理
   - 信任您的开发者账号

---

## 📱 现在可以在真机上测试完整功能了！

✅ Tuya SDK 正常初始化
✅ 设备列表页面
✅ 所有交互功能
✅ 真实设备配对（需要涂鸦账号）

