#!/bin/bash

# Flutter Architecture Test Script
# Bu script tüm testleri çalıştırır

set -e

echo "🧪 Flutter Architecture Test Started"

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
BLUE='\033[0;34m'
NC='\033[0m'

print_status() {
    echo -e "${GREEN}✅ $1${NC}"
}

print_info() {
    echo -e "${BLUE}ℹ️  $1${NC}"
}

print_error() {
    echo -e "${RED}❌ $1${NC}"
}

# Get project root
PROJECT_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$PROJECT_ROOT"

# Test results tracking
FAILED_TESTS=0

# Test function for packages
test_package() {
    local package_name=$1
    local package_path="packages/$package_name"
    
    if [ -d "$package_path" ]; then
        print_info "Testing $package_name..."
        cd "$package_path"
        
        # Run tests
        if flutter test; then
            print_status "$package_name tests passed"
        else
            print_error "$package_name tests failed"
            FAILED_TESTS=$((FAILED_TESTS + 1))
        fi
        
        cd "$PROJECT_ROOT"
    fi
}

# Test all packages
print_info "Testing packages..."
test_package "network_module"
test_package "cache_module"
test_package "asset_module"

# Test main project
print_info "Testing main project..."
if flutter test; then
    print_status "Main project tests passed"
else
    print_error "Main project tests failed"
    FAILED_TESTS=$((FAILED_TESTS + 1))
fi

# Summary
if [ $FAILED_TESTS -eq 0 ]; then
    print_status "🎉 All tests passed successfully!"
    exit 0
else
    print_error "❌ $FAILED_TESTS test suite(s) failed"
    exit 1
fi