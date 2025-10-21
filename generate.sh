#!/bin/bash

# Tuist项目生成脚本
# 用于生成模块化的iOS项目

set -e

# 颜色定义
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# 打印带颜色的消息
print_message() {
    echo -e "${GREEN}✅ $1${NC}"
}

print_warning() {
    echo -e "${YELLOW}⚠️  $1${NC}"
}

print_error() {
    echo -e "${RED}❌ $1${NC}"
}

print_info() {
    echo -e "${BLUE}ℹ️  $1${NC}"
}

# 检查是否安装了Tuist
check_tuist() {
    if ! command -v tuist &> /dev/null; then
        print_error "Tuist未安装，请先安装Tuist"
        echo "安装命令:"
        echo "  brew install tuist/tuist/tuist"
        echo "  或者: curl -Ls https://install.tuist.io | bash"
        exit 1
    fi
    print_message "Tuist已安装"
}

# 清理之前的生成文件
cleanup() {
    print_info "清理之前的生成文件..."
    rm -rf *.xcworkspace
    rm -rf DerivedData
    rm -rf .tuist-version
    print_message "清理完成"
}

# 生成项目
generate_project() {
    print_info "开始生成项目..."
    tuist generate
    print_message "项目生成完成"
}

# 打开工作空间
open_workspace() {
    if [ -f "ExampleMVVM.xcworkspace" ]; then
        print_info "打开Xcode工作空间..."
        open ExampleMVVM.xcworkspace
        print_message "Xcode已打开"
    else
        print_warning "未找到工作空间文件，请检查生成过程"
    fi
}

# 显示项目信息
show_info() {
    print_info "🏗️  Tuist + Clean Architecture MVVM + 涂鸦SDK 项目结构:"
    echo ""
    echo "  📁 ExampleMVVM/"
    echo "    ├── Domain/           - 领域层 (业务实体和用例)"
    echo "    ├── Data/             - 数据层 (数据访问和存储)"
    echo "    ├── Presentation/     - 表现层 (UI和ViewModel)"
    echo "    ├── Infrastructure/   - 基础设施层 (网络和工具)"
    echo "    ├── TuyaSDK/          - 涂鸦SDK模块 (智能家居设备管理)"
    echo "    ├── Application/      - 应用层 (主应用和配置)"
    echo "    └── Resources/        - 资源文件"
    echo ""
    print_info "🎯 架构特点:"
    echo "  ✅ 模块化设计 - 清晰的职责分离"
    echo "  ✅ 依赖注入 - 松耦合架构"
    echo "  ✅ 可测试性 - 每个模块独立测试"
    echo "  ✅ 可维护性 - 易于理解和修改"
    echo "  ✅ 构建优化 - 增量编译，更快构建"
    echo ""
    print_info "📋 可用命令:"
    echo "  ./generate.sh clean    - 清理项目"
    echo "  ./generate.sh build    - 构建项目"
    echo "  ./generate.sh test     - 运行测试"
    echo "  ./generate.sh help     - 显示帮助"
    echo ""
    print_info "📖 更多信息请查看:"
    echo "  - README.md - 项目说明"
    echo "  - docs/ARCHITECTURE.md - 架构文档"
    echo "  - docs/TUIST_README.md - Tuist使用说明"
    echo "  - docs/TUYA_SDK_INTEGRATION.md - 涂鸦SDK集成指南"
}

# 构建项目
build_project() {
    print_info "构建项目..."
    tuist build
    print_message "构建完成"
}

# 运行测试
test_project() {
    print_info "运行测试..."
    tuist test
    print_message "测试完成"
}

# 显示帮助
show_help() {
    echo "Tuist项目生成脚本"
    echo ""
    echo "用法: ./generate.sh [命令]"
    echo ""
    echo "命令:"
    echo "  (无参数)  - 生成项目并打开Xcode"
    echo "  clean     - 清理项目文件"
    echo "  build     - 构建项目"
    echo "  test      - 运行测试"
    echo "  help      - 显示此帮助信息"
    echo ""
    echo "示例:"
    echo "  ./generate.sh"
    echo "  ./generate.sh clean"
    echo "  ./generate.sh build"
}

# 主函数
main() {
    case "${1:-}" in
        "clean")
            cleanup
            ;;
        "build")
            check_tuist
            cleanup
            generate_project
            build_project
            ;;
        "test")
            check_tuist
            test_project
            ;;
        "help")
            show_help
            ;;
        "")
            check_tuist
            cleanup
            generate_project
            open_workspace
            show_info
            ;;
        *)
            print_error "未知命令: $1"
            show_help
            exit 1
            ;;
    esac
}

# 运行主函数
main "$@"
