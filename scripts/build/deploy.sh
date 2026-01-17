#!/bin/bash

# Farmalite Auto Build & Deploy Script
# Author: Auto-generated build script
# Usage: ./scripts/deploy.sh [dev|staging|production]

set -e

# Get project root directory
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_ROOT="$(cd "$SCRIPT_DIR/../.." && pwd)"
BUILD_YAML="$SCRIPT_DIR/build.yaml"

# Change to project root for all operations
cd "$PROJECT_ROOT"

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
PURPLE='\033[0;35m'
CYAN='\033[0;36m'
WHITE='\033[1;37m'
NC='\033[0m' # No Color

# Default values
ENVIRONMENT=""
BUILD_TYPE="release"
UPLOAD_TO_FIREBASE=true
AUTO_INCREMENT_BUILD=true
CLEAN_BUILD=true
OBFUSCATE_BUILD=true

USER_SPECIFIED_BUILD_TYPE=false
USER_SPECIFIED_UPLOAD=false
USER_SPECIFIED_AUTO_INCREMENT=false
USER_SPECIFIED_CLEAN=false
USER_SPECIFIED_OBFUSCATE=false

# Firebase configuration
FIREBASE_PROJECT_ID="ecommerce-dev-aa34c"
# Firebase CI Token (optional - set via environment variable or uncomment to hardcode)
# export FIREBASE_TOKEN="your-token-here"
# Update the Firebase App IDs before enabling distribution for staging/production.
FIREBASE_APP_IDS=(
    "dev:1:103612487509:android:3da157afb60a6d501d41dc"
    "staging:TODO_UPDATE_ANDROID_APP_ID"
    "production:TODO_UPDATE_ANDROID_APP_ID"
)

# Simple YAML parser for environment keys from build.yaml
parse_yaml_env() {
    local env=$1
    local key=$2
    local yaml_file="$BUILD_YAML"
    [ -f "$yaml_file" ] || { echo ""; return 0; }

    if [[ $key == *.*.* ]]; then
        local parent=$(echo "$key" | cut -d'.' -f1)
        local child=$(echo "$key" | cut -d'.' -f2)
        local grandchild=$(echo "$key" | cut -d'.' -f3)
        awk "
        BEGIN { in_envs=0; in_env=0; in_parent=0; in_child=0 }
        /^environments:/ { in_envs=1; next }
        in_envs && /^[^ ]/ { in_envs=0 }
        in_envs && /^  ${env}:/ { in_env=1; next }
        in_envs && in_env && /^  [a-zA-Z]/ && !/^    / { in_env=0 }
        in_envs && in_env && /^    ${parent}:/ { in_parent=1; next }
        in_envs && in_env && in_parent && /^    [a-zA-Z]/ && !/^      / { in_parent=0 }
        in_envs && in_env && in_parent && /^      ${child}:/ { in_child=1; next }
        in_envs && in_env && in_parent && in_child && /^      [a-zA-Z]/ && !/^        / { in_child=0 }
        in_envs && in_env && in_parent && in_child && /^        ${grandchild}:/ {
            gsub(/^        ${grandchild}: */, \"\");
            gsub(/\"/, \"\");
            print;
            exit;
        }
        " "$yaml_file"
    elif [[ $key == *.* ]]; then
        local parent=$(echo "$key" | cut -d'.' -f1)
        local child=$(echo "$key" | cut -d'.' -f2)
        awk "
        BEGIN { in_envs=0; in_env=0; in_parent=0 }
        /^environments:/ { in_envs=1; next }
        in_envs && /^[^ ]/ { in_envs=0 }
        in_envs && /^  ${env}:/ { in_env=1; next }
        in_envs && in_env && /^  [a-zA-Z]/ && !/^    / { in_env=0 }
        in_envs && in_env && /^    ${parent}:/ { in_parent=1; next }
        in_envs && in_env && in_parent && /^    [a-zA-Z]/ && !/^      / { in_parent=0 }
        in_envs && in_env && in_parent && /^      ${child}:/ {
            gsub(/^      ${child}: */, \"\");
            gsub(/\"/, \"\");
            print;
            exit;
        }
        " "$yaml_file"
    else
        awk "
        BEGIN { in_envs=0; in_env=0 }
        /^environments:/ { in_envs=1; next }
        in_envs && /^[^ ]/ { in_envs=0 }
        in_envs && /^  ${env}:/ { in_env=1; next }
        in_envs && in_env && /^  [a-zA-Z]/ && !/^    / { in_env=0 }
        in_envs && in_env && /^    ${key}:/ {
            gsub(/^    ${key}: */, \"\");
            gsub(/\"/, \"\");
            print;
            exit;
        }
        " "$yaml_file"
    fi
}

parse_yaml_default() {
    local key=$1
    local yaml_file="$BUILD_YAML"
    [ -f "$yaml_file" ] || { echo ""; return 0; }

    if [[ $key == *.*.* ]]; then
        local parent=$(echo "$key" | cut -d'.' -f1)
        local child=$(echo "$key" | cut -d'.' -f2)
        local grandchild=$(echo "$key" | cut -d'.' -f3)
        awk "
        BEGIN { in_defaults=0; in_parent=0; in_child=0 }
        /^defaults:/ { in_defaults=1; next }
        in_defaults && /^[a-zA-Z]/ && !/^  / { in_defaults=0 }
        in_defaults && /^  ${parent}:/ { in_parent=1; next }
        in_defaults && in_parent && /^  [a-zA-Z]/ && !/^    / { in_parent=0 }
        in_defaults && in_parent && /^    ${child}:/ { in_child=1; next }
        in_defaults && in_parent && in_child && /^    [a-zA-Z]/ && !/^      / { in_child=0 }
        in_defaults && in_parent && in_child && /^      ${grandchild}:/ {
            gsub(/^      ${grandchild}: */, \"\");
            gsub(/\"/, \"\");
            print;
            exit;
        }
        " "$yaml_file"
    elif [[ $key == *.* ]]; then
        local parent=$(echo "$key" | cut -d'.' -f1)
        local child=$(echo "$key" | cut -d'.' -f2)
        awk "
        BEGIN { in_defaults=0; in_parent=0 }
        /^defaults:/ { in_defaults=1; next }
        in_defaults && /^[a-zA-Z]/ && !/^  / { in_defaults=0 }
        in_defaults && /^  ${parent}:/ { in_parent=1; next }
        in_defaults && in_parent && /^  [a-zA-Z]/ && !/^    / { in_parent=0 }
        in_defaults && in_parent && /^    ${child}:/ {
            gsub(/^    ${child}: */, \"\");
            gsub(/\"/, \"\");
            print;
            exit;
        }
        " "$yaml_file"
    else
        awk "
        BEGIN { in_defaults=0 }
        /^defaults:/ { in_defaults=1; next }
        in_defaults && /^[a-zA-Z]/ && !/^  / { in_defaults=0 }
        in_defaults && /^  ${key}:/ {
            gsub(/^  ${key}: */, \"\");
            gsub(/\"/, \"\");
            print;
            exit;
        }
        " "$yaml_file"
    fi
}

apply_environment_defaults() {
    local build_mode=""
    build_mode=$(parse_yaml_env "$ENVIRONMENT" "setup.build_mode")
    [ -z "$build_mode" ] && build_mode=$(parse_yaml_env "$ENVIRONMENT" "build_mode")
    [ -z "$build_mode" ] && build_mode=$(parse_yaml_default "setup.build_mode")
    [ -z "$build_mode" ] && build_mode=$(parse_yaml_default "build_mode")
    build_mode=$(echo "$build_mode" | tr '[:upper:]' '[:lower:]')
    if [ -n "$build_mode" ] && [ "$USER_SPECIFIED_BUILD_TYPE" = false ]; then
        if [ "$build_mode" = "debug" ]; then
            BUILD_TYPE="debug"
        else
            BUILD_TYPE="release"
        fi
    fi

    local upload=""
    upload=$(parse_yaml_env "$ENVIRONMENT" "setup.upload")
    [ -z "$upload" ] && upload=$(parse_yaml_env "$ENVIRONMENT" "upload")
    [ -z "$upload" ] && upload=$(parse_yaml_default "setup.upload")
    [ -z "$upload" ] && upload=$(parse_yaml_default "upload")
    upload=$(echo "$upload" | tr '[:upper:]' '[:lower:]')
    if [ -n "$upload" ] && [ "$USER_SPECIFIED_UPLOAD" = false ]; then
        if [ "$upload" = "false" ]; then
            UPLOAD_TO_FIREBASE=false
        else
            UPLOAD_TO_FIREBASE=true
        fi
    fi

    local auto_increment=""
    auto_increment=$(parse_yaml_env "$ENVIRONMENT" "setup.auto_increment")
    [ -z "$auto_increment" ] && auto_increment=$(parse_yaml_env "$ENVIRONMENT" "auto_increment")
    [ -z "$auto_increment" ] && auto_increment=$(parse_yaml_default "setup.auto_increment")
    [ -z "$auto_increment" ] && auto_increment=$(parse_yaml_default "auto_increment")
    auto_increment=$(echo "$auto_increment" | tr '[:upper:]' '[:lower:]')
    if [ -n "$auto_increment" ] && [ "$USER_SPECIFIED_AUTO_INCREMENT" = false ]; then
        if [ "$auto_increment" = "false" ]; then
            AUTO_INCREMENT_BUILD=false
        else
            AUTO_INCREMENT_BUILD=true
        fi
    fi

    local clean=""
    clean=$(parse_yaml_env "$ENVIRONMENT" "setup.clean")
    [ -z "$clean" ] && clean=$(parse_yaml_env "$ENVIRONMENT" "clean")
    [ -z "$clean" ] && clean=$(parse_yaml_default "setup.clean")
    [ -z "$clean" ] && clean=$(parse_yaml_default "clean")
    clean=$(echo "$clean" | tr '[:upper:]' '[:lower:]')
    if [ -n "$clean" ] && [ "$USER_SPECIFIED_CLEAN" = false ]; then
        if [ "$clean" = "false" ]; then
            CLEAN_BUILD=false
        else
            CLEAN_BUILD=true
        fi
    fi

    local obfuscate=""
    obfuscate=$(parse_yaml_env "$ENVIRONMENT" "setup.obfuscate")
    [ -z "$obfuscate" ] && obfuscate=$(parse_yaml_env "$ENVIRONMENT" "obfuscate")
    [ -z "$obfuscate" ] && obfuscate=$(parse_yaml_default "setup.obfuscate")
    [ -z "$obfuscate" ] && obfuscate=$(parse_yaml_default "obfuscate")
    obfuscate=$(echo "$obfuscate" | tr '[:upper:]' '[:lower:]')
    if [ -n "$obfuscate" ] && [ "$USER_SPECIFIED_OBFUSCATE" = false ]; then
        if [ "$obfuscate" = "false" ]; then
            OBFUSCATE_BUILD=false
        else
            OBFUSCATE_BUILD=true
        fi
    fi
}

# Progress indicator function
show_progress() {
    local duration=$1
    local task_name=$2
    local progress=0
    local bar_length=50

    echo -e "${CYAN}🚀 $task_name${NC}"
    
    while [ $progress -le 100 ]; do
        local filled_length=$((progress * bar_length / 100))
        local empty_length=$((bar_length - filled_length))
        
        printf "\r${WHITE}["
        printf "%*s" $filled_length | tr ' ' '█'
        printf "%*s" $empty_length | tr ' ' '░'
        printf "] %d%% ${NC}" $progress
        
        if [ $progress -eq 100 ]; then
            echo -e " ${GREEN}✓${NC}"
            break
        fi
        
        progress=$((progress + 2))
        sleep $(echo "scale=2; $duration/50" | bc -l)
    done
}

# Spinner function for real-time tasks
show_spinner() {
    local pid=$1
    local task_name=$2
    local spin='⠋⠙⠹⠸⠼⠴⠦⠧⠇⠏'
    local i=0
    
    echo -e "${CYAN}$task_name${NC}"
    while kill -0 $pid 2>/dev/null; do
        i=$(( (i+1) %10 ))
        printf "\r${YELLOW}${spin:$i:1}${NC} Processing..."
        sleep 0.1
    done
    printf "\r${GREEN}✓${NC} $task_name completed\n"
}

# Print banner
print_banner() {
    echo -e "${PURPLE}"
    echo "╔══════════════════════════════════════════════════════════════╗"
    echo "║                🚀 Farmalite Auto Deploy 🚀                 ║"
    echo "║           Build & Upload Flutter App to Firebase           ║"
    echo "╚══════════════════════════════════════════════════════════════╝"
    echo -e "${NC}"
}

# Show help
show_help() {
    echo -e "${WHITE}Usage: $0 [ENVIRONMENT] [OPTIONS]${NC}"
    echo ""
    echo -e "${YELLOW}Environments:${NC}"
    echo "  dev          Build for development environment"
    echo "  staging      Build for staging environment"
    echo "  production   Build for production environment"
    echo ""
    echo -e "${YELLOW}Options:${NC}"
    echo "  -d, --debug          Build debug version instead of release"
    echo "      --release        Force release build (default)"
    echo "  -n, --no-firebase    Skip Firebase upload"
    echo "      --firebase       Force Firebase upload"
    echo "  -k, --keep-build     Keep current build number"
    echo "      --auto-increment Increment build number"
    echo "  -s, --skip-clean     Skip flutter clean"
    echo "      --clean          Force flutter clean"
    echo "  -o, --obfuscate      Enable obfuscation"
    echo "      --skip-obfuscate Disable obfuscation"
    echo "  -h, --help           Show this help message"
    echo ""
    echo -e "${YELLOW}Examples:${NC}"
    echo "  $0 dev                      # Build dev release and upload"
    echo "  $0 staging --debug          # Build staging debug version"
    echo "  $0 production --no-firebase # Build production without upload"
}

# Validate environment
validate_environment() {
    case $ENVIRONMENT in
        dev|staging|production)
            return 0
            ;;
        *)
            echo -e "${RED}❌ Error: Invalid environment '$ENVIRONMENT'${NC}"
            echo -e "${YELLOW}Valid environments: dev, staging, production${NC}"
            exit 1
            ;;
    esac
}

# Get current version from pubspec.yaml
get_current_version() {
    grep "^version:" pubspec.yaml | cut -d' ' -f2
}

# Increment build number
increment_build_number() {
    local current_version=$(get_current_version)
    local version_part=$(echo $current_version | cut -d'+' -f1)
    local build_part=$(echo $current_version | cut -d'+' -f2)
    local new_build=$((build_part + 1))
    local new_version="${version_part}+${new_build}"
    
    echo -e "${BLUE}📊 Current version: $current_version${NC}"
    echo -e "${BLUE}📊 New version: $new_version${NC}"
    
    # Update pubspec.yaml
    sed -i.bak "s/^version: .*/version: $new_version/" pubspec.yaml
    rm pubspec.yaml.bak
    
    echo $new_version
}

# Clean project
clean_project() {
    if [ "$CLEAN_BUILD" = true ]; then
        echo -e "${CYAN}🧹 Cleaning project...${NC}"
        flutter clean &
        local clean_pid=$!
        show_spinner $clean_pid "Cleaning Flutter project"
        wait $clean_pid
    fi
}

# Get dependencies
get_dependencies() {
    echo -e "${CYAN}📦 Getting dependencies...${NC}"
    flutter pub get &
    local deps_pid=$!
    show_spinner $deps_pid "Getting Flutter dependencies"
    wait $deps_pid
}

# Build APK
build_apk() {
    local version=$(get_current_version)
    local build_flavor=$ENVIRONMENT
    local build_mode=$BUILD_TYPE
    
    echo -e "${CYAN}🔨 Building APK for $build_flavor environment ($build_mode mode)...${NC}"
    echo -e "${BLUE}Version: $version${NC}"
    
    # Prepare obfuscation flags for release builds
    local flutter_args=(build apk --flavor "$build_flavor" --$build_mode)
    if [ "$build_mode" = "release" ]; then
        local split_dir="build/symbols/$build_flavor"
        if [ "$OBFUSCATE_BUILD" = true ]; then
            mkdir -p "$split_dir"
            flutter_args+=(--obfuscate --split-debug-info="$split_dir")
            echo -e "${BLUE}🔒 Obfuscation enabled (split-debug-info: $split_dir)${NC}"
        else
            echo -e "${YELLOW}ℹ️  Obfuscation disabled via setup${NC}"
        fi
    fi

    # Start build process in background
    flutter "${flutter_args[@]}" > build.log 2>&1 &
    local build_pid=$!
    
    # Show progress bar (estimated time based on build type)
    local estimated_time=$([ "$build_mode" = "release" ] && echo "60" || echo "30")
    show_progress $estimated_time "Building APK ($build_mode)"
    
    # Wait for actual build to complete
    wait $build_pid
    local build_exit_code=$?
    
    if [ $build_exit_code -eq 0 ]; then
        echo -e "${GREEN}✅ Build completed successfully!${NC}"
        # Show APK location
        local apk_path="build/app/outputs/apk/$build_flavor/$build_mode"
        local apk_file=$(ls $apk_path/*.apk 2>/dev/null | head -1)
        if [ -n "$apk_file" ]; then
            local apk_size=$(du -h "$apk_file" | cut -f1)
            echo -e "${GREEN}📱 APK: $(basename "$apk_file") (${apk_size})${NC}"
            echo -e "${BLUE}📁 Location: $apk_file${NC}"
        fi
    else
        echo -e "${RED}❌ Build failed! Check build.log for details.${NC}"
        tail -20 build.log
        exit 1
    fi
}

# Check Sentry ProGuard upload status for obfuscated builds
check_sentry_proguard_upload() {
    # Only check for release builds with obfuscation enabled
    if [ "$BUILD_TYPE" != "release" ] || [ "$OBFUSCATE_BUILD" != true ]; then
        return 0
    fi

    echo ""
    echo -e "${CYAN}🔍 Checking Sentry ProGuard mapping upload...${NC}"

    # Check if minifyEnabled in build.gradle.kts
    local build_gradle="$PROJECT_ROOT/android/app/build.gradle.kts"
    if ! grep -q "isMinifyEnabled = true" "$build_gradle" 2>/dev/null; then
        echo -e "${YELLOW}ℹ️  ProGuard/R8 minification not enabled${NC}"
        echo -e "${YELLOW}   Only Flutter obfuscation is active (--split-debug-info)${NC}"
        SENTRY_PROGUARD_UPLOADED="skipped"
        return 0
    fi

    # Check for ProGuard UUID file
    local uuid_file="$PROJECT_ROOT/build/app/intermediates/sentry/${ENVIRONMENT}Release/proguard-uuid/sentry-proguard-uuid.properties"
    if [ ! -f "$uuid_file" ]; then
        echo -e "${YELLOW}⚠️  ProGuard UUID file not found${NC}"
        SENTRY_PROGUARD_UPLOADED="not_found"
        return 0
    fi

    # Extract UUID
    local uuid=$(grep "io.sentry.ProguardUuids" "$uuid_file" | cut -d'=' -f2)
    if [ -z "$uuid" ]; then
        echo -e "${YELLOW}⚠️  ProGuard UUID not found in file${NC}"
        SENTRY_PROGUARD_UPLOADED="no_uuid"
        return 0
    fi

    # Check mapping file
    local mapping_file="$PROJECT_ROOT/build/app/outputs/mapping/${ENVIRONMENT}Release/mapping.txt"
    if [ ! -f "$mapping_file" ]; then
        echo -e "${RED}❌ ProGuard mapping file not generated${NC}"
        SENTRY_PROGUARD_UPLOADED="no_mapping"
        return 0
    fi

    local mapping_size=$(du -h "$mapping_file" | cut -f1)

    # Check upload status by running Gradle task (quick check, should be UP-TO-DATE)
    echo -e "${BLUE}   Verifying upload status...${NC}"
    # Capitalize first letter of environment (dev -> Dev, staging -> Staging)
    local env_capitalized=$(echo "$ENVIRONMENT" | sed 's/^./\U&/')
    cd "$PROJECT_ROOT/android" || return 1
    local upload_check=$(./gradlew :app:uploadSentryProguardMappings${env_capitalized}Release 2>&1 | grep -E "UP-TO-DATE|SUCCESS|Uploaded.*mapping|BUILD SUCCESSFUL" || echo "")
    cd "$PROJECT_ROOT" || return 1

    if [ -n "$upload_check" ]; then
        echo -e "${GREEN}✅ ProGuard mapping uploaded to Sentry${NC}"
        echo -e "${BLUE}   UUID: $uuid${NC}"
        echo -e "${BLUE}   Mapping Size: $mapping_size${NC}"
        echo -e "${BLUE}   File: $(basename "$mapping_file")${NC}"
        echo -e "${BLUE}   Status: Upload verified${NC}"
        SENTRY_PROGUARD_UPLOADED="success"
        SENTRY_PROGUARD_UUID="$uuid"
    else
        echo -e "${YELLOW}⚠️  Upload verification failed - check manually${NC}"
        echo -e "${BLUE}   UUID: $uuid${NC}"
        echo -e "${BLUE}   Mapping Size: $mapping_size${NC}"
        SENTRY_PROGUARD_UPLOADED="unknown"
        SENTRY_PROGUARD_UUID="$uuid"
    fi
}

# Get Firebase App ID for environment
get_firebase_app_id() {
    local env=$1
    # Prefer app_id from build.yaml if available
    local yaml_app_id=$(parse_yaml_env "$env" "app_id")
    if [ -n "$yaml_app_id" ]; then
        echo "$yaml_app_id"
        return 0
    fi
    # Fallback to hardcoded array
    for app_config in "${FIREBASE_APP_IDS[@]}"; do
        if [[ $app_config == $env:* ]]; then
            echo ${app_config#*:}
            return 0
        fi
    done
    echo ""
}

# Generate release notes since last successful upload tag
generate_release_notes() {
    local version=$1
    local env=$2
    local build_mode=$3

    local prev_tag
    prev_tag=$(git describe --tags --match "appdist-${env}-*" --abbrev=0 2>/dev/null || true)

    local changes
    if [ -n "$prev_tag" ]; then
        changes=$(git log --pretty=format:"- %h %s" "${prev_tag}"..HEAD 2>/dev/null || true)
        [ -z "$changes" ] && changes="- No code changes since last upload."
    else
        changes=$(git log -n 20 --pretty=format:"- %h %s" 2>/dev/null || true)
    fi

    cat <<EOF
🚀 Farmalite Build ${version} (${env})

📱 Environment: ${env}
🏗️  Build Mode: ${build_mode}
📅 Build Date: $(date '+%Y-%m-%d %H:%M:%S')
🔢 Version: ${version}

📝 Changes since last upload:
${changes}
EOF
}

# Upload to Firebase with progress
upload_to_firebase() {
    if [ "$UPLOAD_TO_FIREBASE" = false ]; then
        echo -e "${YELLOW}⏭️  Skipping Firebase upload${NC}"
        return 0
    fi
    
    local version=$(get_current_version)
    local build_flavor=$ENVIRONMENT
    local build_mode=$BUILD_TYPE
    local apk_path="build/app/outputs/apk/$build_flavor/$build_mode"
    local apk_file=$(ls $apk_path/*.apk 2>/dev/null | head -1)
    
    if [ -z "$apk_file" ]; then
        echo -e "${RED}❌ APK file not found!${NC}"
        exit 1
    fi
    
    local app_id=$(get_firebase_app_id $build_flavor)
    if [ -z "$app_id" ]; then
        echo -e "${RED}❌ Firebase App ID not found for environment: $build_flavor${NC}"
        exit 1
    fi
    
    echo -e "${CYAN}☁️  Uploading to Firebase App Distribution...${NC}"
    echo -e "${BLUE}📱 APK: $(basename "$apk_file")${NC}"
    echo -e "${BLUE}🎯 Environment: $build_flavor${NC}"
    echo -e "${BLUE}🆔 App ID: $app_id${NC}"
    
    # Resolve distribution group from build.yaml (optional)
    local dist_group
    dist_group=$(parse_yaml_env "$build_flavor" "group")
    if [ -n "$dist_group" ]; then
        echo -e "${BLUE}👥 Group: $dist_group${NC}"
    fi
    
    # Prepare release notes
    local release_notes
    release_notes=$(generate_release_notes "$version" "$build_flavor" "$build_mode")
    
    # Create temporary file for release notes
    local notes_file=$(mktemp)
    echo "$release_notes" > "$notes_file"
    
    # Start upload with progress simulation (no timeout for slow internet)
    (
        local firebase_cmd="firebase appdistribution:distribute \"$apk_file\" --app \"$app_id\" --release-notes-file \"$notes_file\" ${dist_group:+--groups \"$dist_group\"}"
        if [ -n "$FIREBASE_TOKEN" ]; then
            firebase_cmd="$firebase_cmd --token \"$FIREBASE_TOKEN\""
        fi
        firebase_cmd="$firebase_cmd --debug"

        eval $firebase_cmd > upload.log 2>&1
        echo $? > upload_exit_code.tmp
    ) &
    
    local upload_pid=$!
    
    # Show upload progress
    local progress=0
    local upload_time=600 # estimated upload time in seconds (10 minutes for slow internet)
    
    echo -e "${CYAN}📤 Uploading to Firebase...${NC}"
    while kill -0 $upload_pid 2>/dev/null; do
        local filled_length=$((progress * 50 / 100))
        local empty_length=$((50 - filled_length))
        
        printf "\r${WHITE}["
        printf "%*s" $filled_length | tr ' ' '█'
        printf "%*s" $empty_length | tr ' ' '░'
        printf "] %d%% ${NC}" $progress
        
        if [ $progress -lt 95 ]; then
            progress=$((progress + 1))
        fi
        sleep $(echo "scale=2; $upload_time/95" | bc -l)
    done
    
    # Wait for upload to complete
    wait $upload_pid
    local upload_exit_code=$(cat upload_exit_code.tmp 2>/dev/null || echo "1")
    
    printf "\r${WHITE}["
    printf "%*s" 50 | tr ' ' '█'
    printf "] 100%% ${NC}"
    
    # Clean up
    rm -f "$notes_file" upload_exit_code.tmp
    
    if [ "$upload_exit_code" = "0" ]; then
        echo -e " ${GREEN}✓${NC}"
        echo -e "${GREEN}🎉 Upload completed successfully!${NC}"
        echo -e "${BLUE}🔗 Check Firebase Console for distribution link${NC}"
        # Tag this successful upload for future release notes and push tags
        {
          if ! git rev-parse -q --verify "refs/tags/appdist-${build_flavor}-${version}" >/dev/null; then
            git tag -a "appdist-${build_flavor}-${version}" -m "Firebase App Distribution ${version} (${build_flavor})"
          fi
          # Update/move latest tag for this env
          git tag -f -a "appdist-${build_flavor}-latest" -m "Latest App Distribution ${version} (${build_flavor})" >/dev/null 2>&1 || true

          # Determine remote and push tags
          remote=$(git remote 2>/dev/null | head -1)
          [ -z "$remote" ] && remote="origin"
          echo -e "${CYAN}🔖 Pushing tags to '$remote'...${NC}"
          git push "$remote" "appdist-${build_flavor}-${version}" >/dev/null 2>&1 || echo -e "${YELLOW}⚠️  Failed to push version tag. Continue.${NC}"
          git push -f "$remote" "appdist-${build_flavor}-latest" >/dev/null 2>&1 || echo -e "${YELLOW}⚠️  Failed to push latest tag. Continue.${NC}"
        } || true
    elif [ "$upload_exit_code" = "124" ]; then
        echo -e " ${YELLOW}⏰${NC}"
        echo -e "${YELLOW}⚠️  Upload process was interrupted.${NC}"
        echo -e "${CYAN}💡 APK built successfully. You can manually upload using:${NC}"
        echo -e "${WHITE}   firebase appdistribution:distribute \"$apk_file\" --app \"$app_id\"${NC}"
        echo -e "${BLUE}🔗 Or upload via Firebase Console: https://console.firebase.google.com/project/ecommerce-dev-aa34c/appdistribution${NC}"
        echo -e "${GREEN}✅ Build completed successfully, upload can be done manually.${NC}"
    else
        echo -e " ${RED}✗${NC}"
        echo -e "${RED}❌ Upload failed! Check upload.log for details.${NC}"
        [ -f upload.log ] && tail -10 upload.log
        exit 1
    fi
}

# Commit changes
commit_changes() {
    if [ "$AUTO_INCREMENT_BUILD" = true ]; then
        local version=$(get_current_version)
        echo -e "${CYAN}📝 Committing version changes...${NC}"
        
        git add pubspec.yaml
        if git diff --cached --quiet -- pubspec.yaml; then
            git reset HEAD -- pubspec.yaml >/dev/null 2>&1 || true
            echo -e "${YELLOW}⚠️  No version change detected; skipping commit.${NC}"
            return 0
        fi
        git commit -m "build: bump version to $version for $ENVIRONMENT environment"
        echo -e "${GREEN}✅ Version committed to git${NC}"

        # Push commit to remote to keep version in sync
        local remote branch
        remote=$(git remote 2>/dev/null | head -1)
        [ -z "$remote" ] && remote="origin"
        branch=$(git rev-parse --abbrev-ref HEAD 2>/dev/null || echo "")
        if [ -n "$branch" ] && [ "$branch" != "HEAD" ]; then
            echo -e "${CYAN}🌐 Pushing commit to '$remote' on branch '$branch'...${NC}"
            git push "$remote" "$branch" >/dev/null 2>&1 || echo -e "${YELLOW}⚠️  Failed to push commit. Continue.${NC}"
        else
            echo -e "${YELLOW}⚠️  Detached HEAD; skipping commit push.${NC}"
        fi
    fi
}

# Show summary
show_summary() {
    local version=$(get_current_version)
    local build_flavor=$ENVIRONMENT
    local build_mode=$BUILD_TYPE
    
    echo ""
    echo -e "${GREEN}╔══════════════════════════════════════════════════════════════╗${NC}"
    echo -e "${GREEN}║                    🎉 DEPLOYMENT COMPLETE 🎉                ║${NC}"
    echo -e "${GREEN}╚══════════════════════════════════════════════════════════════╝${NC}"
    echo ""
    echo -e "${WHITE}📊 Build Summary:${NC}"
    echo -e "${BLUE}   Environment:     $build_flavor${NC}"
    echo -e "${BLUE}   Build Mode:      $build_mode${NC}"
    echo -e "${BLUE}   Version:         $version${NC}"
    local obfuscate_status
    obfuscate_status=$([ "$OBFUSCATE_BUILD" = true ] && echo "✅ Yes" || echo "❌ No")
    echo -e "${BLUE}   Obfuscation:     $obfuscate_status${NC}"

    # Show Sentry ProGuard upload status
    if [ "$BUILD_TYPE" = "release" ] && [ "$OBFUSCATE_BUILD" = true ]; then
        case "${SENTRY_PROGUARD_UPLOADED:-unknown}" in
            success)
                echo -e "${BLUE}   Sentry Mapping:  ✅ Uploaded (UUID: ${SENTRY_PROGUARD_UUID:0:8}...)${NC}"
                ;;
            skipped)
                echo -e "${BLUE}   Sentry Mapping:  ⏭️  Flutter obfuscation only${NC}"
                ;;
            *)
                echo -e "${BLUE}   Sentry Mapping:  ℹ️  Check logs above${NC}"
                ;;
        esac
    fi

    echo -e "${BLUE}   Firebase Upload: $([ "$UPLOAD_TO_FIREBASE" = true ] && echo "✅ Yes" || echo "❌ No")${NC}"
    echo ""

    # Show Next Steps based on what was done
    local show_next_steps=false
    if [ "$UPLOAD_TO_FIREBASE" = true ] || [ "${SENTRY_PROGUARD_UPLOADED}" = "success" ]; then
        show_next_steps=true
    fi

    if [ "$show_next_steps" = true ]; then
        echo -e "${YELLOW}🔗 Next Steps:${NC}"
        local step_num=1

        if [ "$UPLOAD_TO_FIREBASE" = true ]; then
            echo -e "${WHITE}   $step_num. Check Firebase App Distribution console${NC}"
            step_num=$((step_num + 1))
            echo -e "${WHITE}   $step_num. Share download link with testers${NC}"
            step_num=$((step_num + 1))
        fi

        if [ "${SENTRY_PROGUARD_UPLOADED}" = "success" ]; then
            echo -e "${WHITE}   $step_num. Verify ProGuard mapping in Sentry dashboard:${NC}"
            echo -e "${WHITE}      → https://sentry.io/organizations/flutter_template-au/projects/flutter_template-ecommerce-mobile/settings/proguard/${NC}"
            step_num=$((step_num + 1))
            echo -e "${WHITE}   $step_num. Error logs will be automatically deobfuscated${NC}"
            step_num=$((step_num + 1))
        fi

        if [ "$UPLOAD_TO_FIREBASE" = true ]; then
            echo -e "${WHITE}   $step_num. Monitor crash reports and feedback${NC}"
        fi
    fi
    echo ""
}

# Parse arguments
parse_arguments() {
    while [[ $# -gt 0 ]]; do
        case $1 in
            dev|staging|production)
                ENVIRONMENT="$1"
                shift
                ;;
            -d|--debug)
                BUILD_TYPE="debug"
                USER_SPECIFIED_BUILD_TYPE=true
                shift
                ;;
            --release)
                BUILD_TYPE="release"
                USER_SPECIFIED_BUILD_TYPE=true
                shift
                ;;
            -n|--no-firebase)
                UPLOAD_TO_FIREBASE=false
                USER_SPECIFIED_UPLOAD=true
                shift
                ;;
            --firebase)
                UPLOAD_TO_FIREBASE=true
                USER_SPECIFIED_UPLOAD=true
                shift
                ;;
            -k|--keep-build)
                AUTO_INCREMENT_BUILD=false
                USER_SPECIFIED_AUTO_INCREMENT=true
                shift
                ;;
            --auto-increment)
                AUTO_INCREMENT_BUILD=true
                USER_SPECIFIED_AUTO_INCREMENT=true
                shift
                ;;
            -s|--skip-clean)
                CLEAN_BUILD=false
                USER_SPECIFIED_CLEAN=true
                shift
                ;;
            --clean)
                CLEAN_BUILD=true
                USER_SPECIFIED_CLEAN=true
                shift
                ;;
            -o|--obfuscate)
                OBFUSCATE_BUILD=true
                USER_SPECIFIED_OBFUSCATE=true
                shift
                ;;
            --skip-obfuscate)
                OBFUSCATE_BUILD=false
                USER_SPECIFIED_OBFUSCATE=true
                shift
                ;;
            -h|--help)
                show_help
                exit 0
                ;;
            *)
                echo -e "${RED}❌ Unknown option: $1${NC}"
                show_help
                exit 1
                ;;
        esac
    done
}

# Main execution
main() {
    print_banner
    
    # Parse command line arguments
    parse_arguments "$@"
    
    # Check if environment was provided
    if [ -z "$ENVIRONMENT" ]; then
        echo -e "${RED}❌ Error: Environment not specified${NC}"
        echo ""
        show_help
        exit 1
    fi
    
    # Validate environment
    validate_environment

    # Apply configuration defaults for this environment (unless overridden via CLI)
    apply_environment_defaults
    
    # Check requirements
    echo -e "${CYAN}🔍 Checking requirements...${NC}"
    
    if ! command -v flutter &> /dev/null; then
        echo -e "${RED}❌ Flutter is not installed${NC}"
        exit 1
    fi
    
    if [ "$UPLOAD_TO_FIREBASE" = true ] && ! command -v firebase &> /dev/null; then
        echo -e "${RED}❌ Firebase CLI is not installed${NC}"
        exit 1
    fi
    
    if ! command -v bc &> /dev/null; then
        echo -e "${RED}❌ bc calculator is not installed${NC}"
        exit 1
    fi
    
    echo -e "${GREEN}✅ All requirements met${NC}"

    # Load Firebase token from file if exists and not already set
    if [ -z "$FIREBASE_TOKEN" ] && [ -f "$PROJECT_ROOT/.firebase-token" ]; then
        export FIREBASE_TOKEN=$(cat "$PROJECT_ROOT/.firebase-token" | tr -d '\n')
        echo -e "${BLUE}🔑 Loaded Firebase token from .firebase-token${NC}"
    fi

    # Set Firebase project
    if [ "$UPLOAD_TO_FIREBASE" = true ]; then
        echo -e "${CYAN}🔧 Setting Firebase project...${NC}"
        if [ -n "$FIREBASE_TOKEN" ]; then
            firebase use "$FIREBASE_PROJECT_ID" --token "$FIREBASE_TOKEN"
            echo -e "${GREEN}✅ Using Firebase with CI token${NC}"
        else
            firebase use "$FIREBASE_PROJECT_ID"
        fi
    fi
    
    # Start build process
    echo ""
    echo -e "${WHITE}🚀 Starting build process for ${ENVIRONMENT} environment...${NC}"
    echo ""
    
    # Increment build number if requested
    if [ "$AUTO_INCREMENT_BUILD" = true ]; then
        increment_build_number
    fi
    
    # Execute build steps
    clean_project
    get_dependencies
    build_apk

    # Check Sentry ProGuard upload for obfuscated builds
    check_sentry_proguard_upload

    # Upload to Firebase
    upload_to_firebase
    
    # Commit changes
    commit_changes
    
    # Show summary
    show_summary
}

# Execute main function with all arguments
main "$@"
