# Makefile for Tuist-based iOS Clean Architecture MVVM Project

.PHONY: help install generate clean build test lint format open

# 默认目标
.DEFAULT_GOAL := help

# 显示帮助信息
help:
	@echo "🏗️  Tuist iOS Clean Architecture MVVM Project"
	@echo ""
	@echo "可用命令:"
	@echo "  make install    - 安装Tuist"
	@echo "  make generate   - 生成项目"
	@echo "  make clean      - 清理项目文件"
	@echo "  make build      - 构建项目"
	@echo "  make test       - 运行测试"
	@echo "  make lint       - 代码检查"
	@echo "  make format     - 代码格式化"
	@echo "  make open       - 打开Xcode工作空间"
	@echo "  make help       - 显示此帮助信息"
	@echo ""
	@echo "优化后的项目结构:"
	@echo "  📁 ExampleMVVM/"
	@echo "    ├── Domain/           - 领域层"
	@echo "    ├── Data/             - 数据层"
	@echo "    ├── Presentation/     - 表现层"
	@echo "    ├── Infrastructure/   - 基础设施层"
	@echo "    ├── Application/      - 应用层"
	@echo "    └── ios_core_sdk/     - 涂鸦SDK"
	@echo "  📁 scripts/             - 构建脚本"
	@echo "  📁 docs/                - 项目文档"
	@echo "  📁 templates/           - 项目模板"

# 安装Tuist
install:
	@echo "📦 安装Tuist..."
	@if command -v brew >/dev/null 2>&1; then \
		brew install tuist/tuist/tuist; \
	else \
		curl -Ls https://install.tuist.io | bash; \
	fi
	@echo "✅ Tuist安装完成"

# 生成项目
generate:
	@echo "🚀 生成项目..."
	@./generate.sh
	@echo "✅ 项目生成完成"

# 清理项目
clean:
	@echo "🧹 清理项目文件..."
	@./generate.sh clean
	@echo "✅ 清理完成"

# 构建项目
build:
	@echo "🔨 构建项目..."
	@./generate.sh build
	@echo "✅ 构建完成"

# 运行测试
test:
	@echo "🧪 运行测试..."
	@./generate.sh test
	@echo "✅ 测试完成"

# 代码检查
lint:
	@echo "🔍 代码检查..."
	@if command -v swiftlint >/dev/null 2>&1; then \
		swiftlint lint; \
	else \
		echo "⚠️  SwiftLint未安装，跳过代码检查"; \
	fi

# 代码格式化
format:
	@echo "✨ 代码格式化..."
	@if command -v swiftlint >/dev/null 2>&1; then \
		swiftlint --fix; \
	else \
		echo "⚠️  SwiftLint未安装，跳过代码格式化"; \
	fi

# 打开Xcode工作空间
open:
	@echo "🔧 打开Xcode工作空间..."
	@if [ -f "ExampleMVVM.xcworkspace" ]; then \
		open ExampleMVVM.xcworkspace; \
	else \
		echo "❌ 工作空间文件不存在，请先运行 'make generate'"; \
	fi

# 完整设置（安装+生成+打开）
setup: install generate open
	@echo "🎉 项目设置完成！"
