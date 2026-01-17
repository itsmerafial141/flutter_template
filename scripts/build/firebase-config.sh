#!/bin/bash

# Firebase Configuration for Farmalite Project
# This file contains Firebase project and app configurations

# Firebase Project Configuration
export FIREBASE_PROJECT_ID="ecommerce-dev-aa34c"
export FIREBASE_PROJECT_NUMBER="103612487509"

# Firebase App IDs for different environments
# Format: environment:app_id
# TODO: Replace staging/production IDs with the actual Firebase app IDs before enabling uploads.
export FIREBASE_APP_IDS=(
    "dev:1:103612487509:android:3da157afb60a6d501d41dc"
    "staging:TODO_UPDATE_ANDROID_APP_ID"
    "production:TODO_UPDATE_ANDROID_APP_ID"
)

# Distribution Groups
export FIREBASE_GROUPS=(
    "internal-testers"
    "qa-team"
    "release-team"
)

# Default settings
export DEFAULT_GROUP="internal-testers"
export AUTO_INCREMENT_BUILD=true
export CLEAN_BUILD_DEFAULT=true

echo "Firebase configuration loaded successfully!"
echo "Project ID: $FIREBASE_PROJECT_ID"
echo "Available environments: dev, staging, production"
