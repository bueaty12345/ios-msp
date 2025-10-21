# Podfile for Tuist + Clean Architecture MVVM with Tuya SDK
# 涂鸦SDK集成配置 - 更新到最新版本

source 'https://github.com/CocoaPods/Specs.git'
source 'https://github.com/TuyaInc/TuyaPublicSpecs.git'
source 'https://github.com/tuya/tuya-pod-specs.git'

platform :ios, '13.0'

# 全局配置
install! 'cocoapods', :deterministic_uuids => false

# 主应用Target
target 'ExampleMVVM' do
  use_frameworks!
  
  # 涂鸦SDK核心依赖 - 使用最新版本
  pod 'ThingSmartHomeKit', '~> 6.7.0'
  
  # 构建和获取 ThingSmartCryption：从 IoT Tuya 开发者中心 构建并获取 ThingSmartCryption
  # 购买正式版后，需重新在 IoT 平台重新构建 SDK，并下载相关的 ZIP 文件
  pod 'ThingSmartCryption', :path => './ExampleMVVM/ios_core_sdk'
  
  # 其他依赖
  pod 'Alamofire', '~> 5.0'
  pod 'RxSwift', '~> 6.0'
  pod 'RxCocoa', '~> 6.0'
end

# 测试Target
target 'ExampleMVVMTests' do
  inherit! :search_paths
  use_frameworks!
  
  # 测试依赖
  pod 'Quick', '~> 4.0'
  pod 'Nimble', '~> 9.0'
end

# UI测试Target
target 'ExampleMVVMUITests' do
  inherit! :search_paths
  use_frameworks!
end

# Widget扩展Target (如果需要)
target 'ExampleMVVMWidget' do
  use_frameworks!
  
  # 所有扩展程序 target ，只要引入 ThingSmartHomeKit 则必须同时引入 ThingSmartCryption
  pod "ThingSmartCryption", :path => './ExampleMVVM/ios_core_sdk'
  pod "ThingSmartHomeKit"
  
  # ThingSmartBusinessExtensionKit 不仅包含了 ThingSmartHomeKit 的所有功能，还提供了更多便捷的扩展能力。
  pod "ThingSmartBusinessExtensionKit"
end

# 后安装脚本 - 涂鸦SDK最新配置
post_install do |installer|
  installer.pods_project.targets.each do |target|
    target.build_configurations.each do |config|
      # 设置最低部署目标
      config.build_settings["IPHONEOS_DEPLOYMENT_TARGET"] = "11.0"
      
      # 排除模拟器arm64架构 (涂鸦SDK要求)
      config.build_settings["EXCLUDED_ARCHS[sdk=iphonesimulator*]"] = "arm64"
      
      # 设置开发团队ID (请替换为您的TeamID)
      config.build_settings["DEVELOPMENT_TEAM"] = "your_teamid"
      
      # 设置Swift版本
      config.build_settings['SWIFT_VERSION'] = '5.0'
      
      # 对于扩展程序，设置APPLICATION_EXTENSION_API_ONLY
      if target.name.include?('Widget') || target.name.include?('Extension')
        config.build_settings['APPLICATION_EXTENSION_API_ONLY'] = 'NO'
      end
      
      # 禁用Bitcode (涂鸦SDK不支持Bitcode)
      config.build_settings['ENABLE_BITCODE'] = 'NO'
      
      # 设置其他构建设置
      config.build_settings['ALWAYS_EMBED_SWIFT_STANDARD_LIBRARIES'] = 'YES'
      config.build_settings['CLANG_WARN_QUOTED_INCLUDE_IN_FRAMEWORK_HEADER'] = 'NO'
    end
  end
end
