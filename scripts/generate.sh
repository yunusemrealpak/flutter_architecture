#!/bin/bash

# Flutter Architecture Code Generation Script
# Bu script sadece code generation yapar

set -e

echo "🔧 Flutter Architecture Code Generation Started"

# Colors for output
GREEN='\033[0;32m'
BLUE='\033[0;34m'
NC='\033[0m'

print_status() {
    echo -e "${GREEN}✅ $1${NC}"
}

print_info() {
    echo -e "${BLUE}ℹ️  $1${NC}"
}

# Get project root
PROJECT_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$PROJECT_ROOT"

# Code generation function for packages
generate_package() {
    local package_name=$1
    local package_path="packages/$package_name"
    
    if [ -d "$package_path" ]; then
        print_info "Generating code for $package_name..."
        cd "$package_path"
        
        # Check if build_runner is available
        if [ -f "pubspec.yaml" ] && grep -q "build_runner" pubspec.yaml; then
            flutter pub get
            flutter packages pub run build_runner build --delete-conflicting-outputs
            print_status "$package_name code generation completed"
        else
            print_info "$package_name doesn't need code generation"
        fi
        
        cd "$PROJECT_ROOT"
    fi
}

# Generate code for all packages
print_info "Generating code for packages..."
generate_package "network_module"
generate_package "cache_module"
generate_package "asset_module"

# Generate code for main project
print_info "Generating code for main project..."
flutter pub get
flutter packages pub run build_runner build --delete-conflicting-outputs

print_status "🎉 All code generation completed successfully!"