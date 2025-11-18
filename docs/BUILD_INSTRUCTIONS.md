# Build Instructions
## Ayden Moussa and Amin's Adventure

Complete guide to building and running the game on iOS devices.

---

## Prerequisites

### Required Software

1. **macOS** 12.0 (Monterey) or later
2. **Xcode** 15.0 or later
   - Download from Mac App Store
   - Or download from [Apple Developer](https://developer.apple.com/xcode/)
3. **iOS Simulator** (included with Xcode)
4. **Apple Developer Account** (free tier works for development)

### Verify Installation

```bash
# Check Xcode version
xcodebuild -version
# Should output: Xcode 15.0 or higher

# Check available simulators
xcrun simctl list devices available

# Check Swift version
swift --version
# Should output: Swift 5.x
```

---

## Setting Up the Project

### Option 1: Using Xcode (Recommended)

Since this project structure exists as source files, you need to create an Xcode project:

#### Step 1: Create New Project

1. Open Xcode
2. File → New → Project
3. Select "Game" template (under iOS)
4. Click "Next"

#### Step 2: Configure Project

- **Product Name**: `AydenAndAminsAdventure`
- **Team**: Select your development team (or "None" for testing)
- **Organization Identifier**: `com.yourname` (use your own)
- **Bundle Identifier**: Will be `com.yourname.AydenAndAminsAdventure`
- **Interface**: Storyboard
- **Language**: Swift
- **Game Technology**: SpriteKit
- **Include Tests**: Optional (recommended)

#### Step 3: Save Project

- Choose location: Inside the `AM` directory
- Create: `AM/AydenAndAminsAdventure/`

#### Step 4: Replace Template Files

1. Delete Xcode's template files:
   - `GameScene.swift` (we have our own)
   - `GameScene.sks`
   - Default view controller if present

2. Add all source files from `AydenAndAminsAdventure/` directory:
   - Right-click on project in Navigator
   - Add Files to "AydenAndAminsAdventure"
   - Select all Swift files in appropriate folders
   - Check "Copy items if needed"
   - Add to target

### Option 2: Manual Project Setup

If you're comfortable with Xcode project files, here's the structure:

```
AydenAndAminsAdventure.xcodeproj/
└── project.pbxproj

Build Settings:
- Deployment Target: iOS 14.0
- Swift Language Version: Swift 5
- Product Name: AydenAndAminsAdventure
- Product Bundle Identifier: com.yourname.AydenAndAminsAdventure
```

---

## Project Configuration

### Info.plist Settings

Create or update `Info.plist`:

```xml
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
<dict>
    <key>CFBundleDevelopmentRegion</key>
    <string>$(DEVELOPMENT_LANGUAGE)</string>
    <key>CFBundleExecutable</key>
    <string>$(EXECUTABLE_NAME)</string>
    <key>CFBundleIdentifier</key>
    <string>$(PRODUCT_BUNDLE_IDENTIFIER)</string>
    <key>CFBundleName</key>
    <string>$(PRODUCT_NAME)</string>
    <key>CFBundlePackageType</key>
    <string>$(PRODUCT_BUNDLE_PACKAGE_TYPE)</string>
    <key>CFBundleShortVersionString</key>
    <string>1.0</string>
    <key>CFBundleVersion</key>
    <string>1</string>
    <key>UIRequiredDeviceCapabilities</key>
    <array>
        <string>armv7</string>
    </array>
    <key>UISupportedInterfaceOrientations</key>
    <array>
        <string>UIInterfaceOrientationLandscapeLeft</string>
        <string>UIInterfaceOrientationLandscapeRight</string>
    </array>
    <key>UISupportedInterfaceOrientations~ipad</key>
    <array>
        <string>UIInterfaceOrientationLandscapeLeft</string>
        <string>UIInterfaceOrientationLandscapeRight</string>
    </array>
    <key>UIStatusBarHidden</key>
    <true/>
    <key>UIViewControllerBasedStatusBarAppearance</key>
    <false/>
    <key>UIRequiresFullScreen</key>
    <true/>
    <key>UILaunchStoryboardName</key>
    <string>LaunchScreen</string>
</dict>
</plist>
```

### Build Settings

In Xcode, configure these settings:

#### General Tab
- **Display Name**: Ayden & Amin's Adventure
- **Bundle Identifier**: com.yourname.AydenAndAminsAdventure
- **Version**: 1.0
- **Build**: 1
- **Deployment Target**: iOS 14.0
- **Device Orientation**: Landscape Left, Landscape Right only
- **Status Bar**: Hidden

#### Signing & Capabilities
- **Automatically manage signing**: ✓ (for development)
- **Team**: Your development team
- **Bundle Identifier**: Must be unique

#### Build Settings
- **Swift Language Version**: Swift 5
- **Enable Bitcode**: No (deprecated)
- **Optimization Level**:
  - Debug: None [-Onone]
  - Release: Optimize for Speed [-O]

---

## Building the Project

### Build for Simulator

1. Select target device:
   - Click device selector in toolbar
   - Choose "iPhone 15 Pro" or "iPad Pro"

2. Build and run:
   ```bash
   # Command line
   xcodebuild -scheme AydenAndAminsAdventure \
              -sdk iphonesimulator \
              -configuration Debug \
              build

   # Or press Cmd+R in Xcode
   ```

3. Wait for build to complete
4. Game will launch in simulator

### Build for Physical Device

#### Prerequisites
- iPhone or iPad with iOS 14.0+
- Lightning/USB-C cable
- Device added to your Apple Developer account

#### Steps

1. **Connect Device**
   - Connect iPhone/iPad via cable
   - Trust computer on device

2. **Select Device**
   - In Xcode, device selector should show your device
   - Select your physical device

3. **Configure Signing**
   - Go to Signing & Capabilities
   - Select your team
   - Xcode will provision device automatically

4. **Build and Run**
   - Press Cmd+R
   - On device: Settings → General → Device Management
   - Trust your developer certificate
   - Launch game

### Build for Release (App Store)

```bash
# Archive build
xcodebuild -scheme AydenAndAminsAdventure \
           -sdk iphoneos \
           -configuration Release \
           archive \
           -archivePath ./build/AydenAndAminsAdventure.xcarchive

# Export for App Store
xcodebuild -exportArchive \
           -archivePath ./build/AydenAndAminsAdventure.xcarchive \
           -exportPath ./build \
           -exportOptionsPlist ExportOptions.plist
```

---

## Troubleshooting

### Common Build Errors

#### Error: "No such module 'SpriteKit'"
**Solution**:
- Ensure deployment target is iOS 14.0+
- SpriteKit is included by default in iOS SDK

#### Error: "Command PhaseScriptExecution failed"
**Solution**:
- Clean build folder (Shift+Cmd+K)
- Delete derived data:
  ```bash
  rm -rf ~/Library/Developer/Xcode/DerivedData
  ```
- Rebuild

#### Error: "Signing for 'AydenAndAminsAdventure' requires a development team"
**Solution**:
- Go to Signing & Capabilities
- Select "Automatically manage signing"
- Choose your team from dropdown
- Or use "Personal Team" (free)

#### Error: "Unable to install app"
**Solution** (Device):
- Ensure device is unlocked
- Check cable connection
- Restart Xcode and device
- Re-trust computer on device

#### Error: "The app could not be launched because it has an invalid code signature"
**Solution**:
- Clean build folder
- Delete app from device
- Rebuild and reinstall

### Performance Issues

#### Simulator Running Slowly
**Solutions**:
- Use newer simulator (iPhone 15 vs iPhone 8)
- Close other apps
- Reduce graphics quality settings
- Run on physical device instead

#### Low Frame Rate on Device
**Solutions**:
- Check if DEBUG flags are enabled (disable for release)
- Profile with Instruments
- Reduce particle count
- Optimize sprite count

### Runtime Issues

#### App Crashes on Launch
**Check**:
1. Console for error messages
2. Exception breakpoint set?
3. All assets referenced exist?
4. Info.plist configured correctly?

#### Touches Not Responding
**Check**:
1. `isUserInteractionEnabled = true` on nodes
2. Z-position of interactive nodes is correct
3. Node has size > 0

#### Audio Not Playing
**Check**:
1. Audio files added to bundle
2. File names match constants
3. Device not muted
4. Simulator audio enabled

---

## Testing

### Unit Tests

Run unit tests:
```bash
# Command line
xcodebuild test \
  -scheme AydenAndAminsAdventure \
  -destination 'platform=iOS Simulator,name=iPhone 15 Pro'

# Or press Cmd+U in Xcode
```

### UI Tests

Create UI tests for:
- Scene transitions
- Button interactions
- Gameplay mechanics

### Manual Testing Checklist

- [ ] Launch app successfully
- [ ] Main menu displays correctly
- [ ] Play button starts game
- [ ] Level select shows levels
- [ ] Settings open and save
- [ ] Gameplay is smooth (60 FPS)
- [ ] Player controls respond
- [ ] Enemies behave correctly
- [ ] Collectibles can be collected
- [ ] Level completion works
- [ ] Progress saves correctly
- [ ] App survives background/foreground
- [ ] No memory leaks
- [ ] Works on iPhone and iPad
- [ ] Landscape orientation locked

---

## Debugging

### Enabling Debug Features

In `Constants.swift`, add debug flags:

```swift
#if DEBUG
struct Debug {
    static let showFPS = true
    static let showNodeCount = true
    static let showPhysics = true
    static let godMode = false
    static let unlockAllLevels = true
    static let skipLevelSelect = false
}
#endif
```

Use in scenes:

```swift
#if DEBUG
if Debug.showFPS {
    view.showsFPS = true
    view.showsNodeCount = true
}

if Debug.showPhysics {
    view.showsPhysics = true
}
#endif
```

### Xcode Debugger

#### Breakpoints
- Click line number to add breakpoint
- Conditional: Right-click → Edit Breakpoint
- Log message without stopping

#### LLDB Commands
```lldb
# Print variable
po player.position

# Print health
p player.health

# Continue execution
continue

# Step over
next

# Step into
step
```

### Instruments

Profile performance:
1. Product → Profile (Cmd+I)
2. Choose template:
   - **Time Profiler**: CPU usage
   - **Allocations**: Memory usage
   - **Leaks**: Memory leaks
   - **Core Animation**: FPS and rendering
   - **Energy Log**: Battery usage

---

## Deployment

### App Store Submission

#### Prepare Assets

1. **App Icon**
   - All required sizes in Assets.xcassets
   - Use [AppIconizer](https://appicon.co) to generate sizes

2. **Screenshots**
   - iPhone: 6.5", 5.5"
   - iPad: 12.9"
   - Use simulator to capture

3. **Privacy Policy** (if collecting data)
   - Host on web server
   - Link in App Store listing

#### App Store Connect

1. Create app listing
2. Fill out metadata
3. Upload build via Xcode Organizer
4. Submit for review

### TestFlight

Beta testing:

1. Archive build in Xcode
2. Upload to App Store Connect
3. Enable TestFlight
4. Add beta testers
5. Distribute

---

## Continuous Integration

### GitHub Actions Example

Create `.github/workflows/ios.yml`:

```yaml
name: iOS Build

on: [push, pull_request]

jobs:
  build:
    runs-on: macos-latest

    steps:
    - uses: actions/checkout@v3

    - name: Select Xcode
      run: sudo xcode-select -s /Applications/Xcode_15.0.app

    - name: Build
      run: |
        xcodebuild clean build \
          -scheme AydenAndAminsAdventure \
          -sdk iphonesimulator \
          -destination 'platform=iOS Simulator,name=iPhone 15 Pro'

    - name: Test
      run: |
        xcodebuild test \
          -scheme AydenAndAminsAdventure \
          -sdk iphonesimulator \
          -destination 'platform=iOS Simulator,name=iPhone 15 Pro'
```

---

## Performance Targets

### Minimum Requirements

| Metric | Target | Acceptable | Poor |
|--------|--------|------------|------|
| Frame Rate | 60 FPS | 55+ FPS | <50 FPS |
| Launch Time | <2s | <3s | >3s |
| Level Load | <1s | <2s | >2s |
| Memory Usage | <100 MB | <150 MB | >200 MB |
| App Size | <100 MB | <150 MB | >200 MB |

### Optimization Tips

1. **Profile First**: Use Instruments before optimizing
2. **Texture Atlases**: Combine sprites to reduce draw calls
3. **Object Pooling**: Reuse game objects
4. **Culling**: Disable off-screen objects
5. **Lazy Loading**: Load assets on demand

---

## Version Control

### Git Best Practices

```bash
# Initialize git (if not already)
git init

# Add .gitignore
cat > .gitignore << EOF
# Xcode
*.xcworkspace
xcuserdata/
DerivedData/
*.xcuserstate

# Build products
build/
*.ipa
*.dSYM.zip

# CocoaPods (if used)
Pods/

# fastlane (if used)
fastlane/report.xml
fastlane/screenshots

# macOS
.DS_Store

# App Packaging
*.ipa
*.dSYM.zip
*.dSYM
EOF

# Commit
git add .
git commit -m "Initial commit: Complete game implementation"
```

---

## Additional Resources

- [Apple Developer Documentation](https://developer.apple.com/documentation/)
- [SpriteKit Programming Guide](https://developer.apple.com/documentation/spritekit)
- [Xcode Help](https://help.apple.com/xcode/)
- [iOS App Distribution Guide](https://developer.apple.com/app-store/submitting/)

---

## Support

If you encounter issues:

1. Check this guide's Troubleshooting section
2. Review error messages carefully
3. Search [Stack Overflow](https://stackoverflow.com/questions/tagged/spritekit)
4. Check [Apple Developer Forums](https://developer.apple.com/forums/)
5. Create an issue on GitHub with:
   - Xcode version
   - iOS version
   - Error message
   - Steps to reproduce

---

**Happy Building! 🎮**
