# CocoaPods 安装指南

本项目需要 CocoaPods 来管理依赖。以下是多种安装方法。

## 方法 1: 使用 gem 安装（推荐）

```bash
# 需要管理员权限
sudo gem install cocoapods

# 验证安装
pod --version
```

## 方法 2: 用户级安装（无需 sudo）

```bash
# 安装到用户目录
gem install cocoapods --user-install

# 查找安装路径
gem environment

# 添加到 PATH
# 对于 zsh（macOS 默认）
echo 'export PATH=$HOME/.gem/ruby/2.6.0/bin:$PATH' >> ~/.zshrc
source ~/.zshrc

# 对于 bash
echo 'export PATH=$HOME/.gem/ruby/2.6.0/bin:$PATH' >> ~/.bash_profile
source ~/.bash_profile

# 验证安装
pod --version
```

## 方法 3: 使用 Homebrew

```bash
# 安装 Homebrew（如果未安装）
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"

# 使用 Homebrew 安装 CocoaPods
brew install cocoapods

# 验证安装
pod --version
```

## 安装后

安装完成后，返回项目目录并安装依赖：

```bash
cd /Users/koko/Desktop/workspace/ios-msp
pod install
```

成功后会生成：
- `Pods/` 目录
- `Podfile.lock` 文件
- `ExampleMVVM.xcworkspace` 工作空间

然后使用以下命令打开项目：

```bash
open ExampleMVVM.xcworkspace
```

## 故障排除

### 问题: 权限错误

```bash
# 使用用户级安装（方法2）
gem install cocoapods --user-install
```

### 问题: Ruby 版本太旧

```bash
# 安装 rbenv
brew install rbenv

# 安装新版本 Ruby
rbenv install 3.0.0
rbenv global 3.0.0

# 重新安装 CocoaPods
gem install cocoapods
```

### 问题: 网络连接问题

```bash
# 使用国内镜像
gem sources --remove https://rubygems.org/
gem sources --add https://gems.ruby-china.com/
gem sources -l

# 然后安装
gem install cocoapods
```

