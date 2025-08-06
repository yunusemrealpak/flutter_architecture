#!/bin/bash

# Flutter Architecture Build Script
# Bu script tüm modülleri ve ana projeyi build eder

set -e  # Exit on any error

echo "🚀 Flutter Architecture Build Started"

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Function to print colored output
print_status() {
    echo -e "${GREEN}✅ $1${NC}"
}

print_info() {
    echo -e "${BLUE}ℹ️  $1${NC}"
}

print_warning() {
    echo -e "${YELLOW}⚠️  $1${NC}"
}

print_error() {
    echo -e "${RED}❌ $1${NC}"
}

# Get project root directory
PROJECT_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$PROJECT_ROOT"

print_info "Project root: $PROJECT_ROOT"

# Build function for packages
build_package() {
    local package_name=$1
    local package_path="packages/$package_name"
    
    if [ -d "$package_path" ]; then
        print_info "Building $package_name..."
        cd "$package_path"
        
        # Get dependencies
        flutter pub get
        
        # Run code generation if needed
        if [ -f "pubspec.yaml" ] && grep -q "build_runner" pubspec.yaml; then
            print_info "Running code generation for $package_name..."
            flutter packages pub run build_runner build --delete-conflicting-outputs
        fi
        
        # Analyze package
        flutter analyze
        
        # Run tests
        flutter test
        
        print_status "$package_name build completed"
        cd "$PROJECT_ROOT"
    else
        print_warning "Package $package_name not found, skipping..."
    fi
}

# Build all packages
print_info "Building packages..."
build_package "network_module"
build_package "cache_module" 
build_package "asset_module"

# Build main project
print_info "Building main project..."
flutter pub get
flutter packages pub run build_runner build --delete-conflicting-outputs
flutter analyze
flutter test

print_status "🎉 All builds completed successfully!"