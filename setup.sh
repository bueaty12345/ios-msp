#!/bin/bash

# iOS MVVM 项目设置脚本
# 用于初始化项目并安装所有依赖

set -e

echo "========================================="
echo "🚀 iOS Clean Architecture MVVM 项目设置"
echo "========================================="
echo ""

# 检查是否在项目根目录
if [ ! -f "Podfile" ]; then
    echo "❌ 错误：请在项目根目录运行此脚本"
    exit 1
fi

# 1. 检查并安装 CocoaPods
echo "📦 步骤 1/3: 检查 CocoaPods..."
if ! command -v pod &> /dev/null; then
    echo "⚠️  CocoaPods 未安装，正在安装..."
    
    # 尝试使用 gem 安装
    if command -v gem &> /dev/null; then
        echo "使用 gem 安装 CocoaPods..."
        sudo gem install cocoapods
    # 尝试使用 brew 安装
    elif command -v brew &> /dev/null; then
        echo "使用 Homebrew 安装 CocoaPods..."
        brew install cocoapods
    else
        echo "❌ 错误：无法自动安装 CocoaPods"
        echo "请手动安装 CocoaPods："
        echo "  sudo gem install cocoapods"
        echo "或者："
        echo "  brew install cocoapods"
        exit 1
    fi
else
    echo "✅ CocoaPods 已安装 ($(pod --version))"
fi

# 2. 安装依赖
echo ""
echo "📥 步骤 2/3: 安装项目依赖..."
echo "这可能需要几分钟时间..."

# 清理旧的 Pod 缓存（可选）
# pod cache clean --all

# 安装依赖
pod install --repo-update

if [ $? -eq 0 ]; then
    echo "✅ 依赖安装成功"
else
    echo "❌ 依赖安装失败"
    echo "尝试运行: pod install --verbose 查看详细错误"
    exit 1
fi

# 3. 验证安装
echo ""
echo "🔍 步骤 3/3: 验证安装..."

if [ -d "Pods" ] && [ -f "ExampleMVVM.xcworkspace" ]; then
    echo "✅ 项目设置完成！"
    echo ""
    echo "========================================="
    echo "📱 下一步操作："
    echo "========================================="
    echo ""
    echo "1. 使用 Xcode 打开工作空间（不是 .xcodeproj）："
    echo "   open ExampleMVVM.xcworkspace"
    echo ""
    echo "2. 在 Xcode 中："
    echo "   - 选择你的开发团队（Signing & Capabilities）"
    echo "   - 修改 Bundle Identifier（如需要）"
    echo "   - 连接 iOS 设备（涂鸦 SDK 不支持模拟器）"
    echo ""
    echo "3. 配置涂鸦 SDK："
    echo "   - 编辑 ExampleMVVM/Resources/TuyaSDK-Config.plist"
    echo "   - 填入你的 App Key 和 Secret Key"
    echo ""
    echo "4. 运行项目 (⌘R)"
    echo ""
    echo "========================================="
    echo "⚠️  重要提示"
    echo "========================================="
    echo ""
    echo "• 涂鸦 SDK 需要在真机上运行"
    echo "• 需要有效的开发者账号进行签名"
    echo "• 确保已在涂鸦开发者平台创建应用"
    echo ""
else
    echo "⚠️  警告：安装可能不完整"
    echo "请检查上面的错误信息"
fi

