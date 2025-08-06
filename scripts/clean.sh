#!/bin/bash

# Flutter Architecture Clean Script
# Bu script tüm build artifactları temizler

set -e

echo "🧹 Flutter Architecture Clean Started"

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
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

# Clean function for packages
clean_package() {
    local package_name=$1
    local package_path="packages/$package_name"
    
    if [ -d "$package_path" ]; then
        print_info "Cleaning $package_name..."
        cd "$package_path"
        
        # Flutter clean
        flutter clean
        
        # Remove build artifacts
        rm -rf .dart_tool/
        rm -rf build/
        rm -rf .packages
        rm -f pubspec.lock
        
        # Remove generated files
        find . -name "*.g.dart" -delete
        find . -name "*.freezed.dart" -delete
        find . -name "*.config.dart" -delete
        find . -name "*.injectable.dart" -delete
        
        print_status "$package_name cleaned"
        cd "$PROJECT_ROOT"
    fi
}

# Clean all packages
print_info "Cleaning packages..."
clean_package "network_module"
clean_package "cache_module"
clean_package "asset_module"

# Clean main project
print_info "Cleaning main project..."
flutter clean

# Remove build artifacts
rm -rf .dart_tool/
rm -rf build/
rm -rf .packages
rm -f pubspec.lock

# Remove generated files
find . -name "*.g.dart" -delete
find . -name "*.freezed.dart" -delete
find . -name "*.config.dart" -delete
find . -name "*.injectable.dart" -delete

print_status "🎉 All projects cleaned successfully!"