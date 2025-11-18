# Development Guide
## Ayden Moussa and Amin's Adventure

This guide provides detailed information for developers working on the game.

---

## Table of Contents

1. [Getting Started](#getting-started)
2. [Code Organization](#code-organization)
3. [Core Systems](#core-systems)
4. [Adding New Content](#adding-new-content)
5. [Best Practices](#best-practices)
6. [Debugging](#debugging)
7. [Performance Optimization](#performance-optimization)
8. [Common Tasks](#common-tasks)

---

## Getting Started

### Environment Setup

1. **Install Xcode** (version 15.0 or later)
   ```bash
   # Check Xcode version
   xcodebuild -version
   ```

2. **Clone the repository**
   ```bash
   git clone <repository-url>
   cd AM
   ```

3. **Open the project**
   ```bash
   cd AydenAndAminsAdventure
   # Create .xcodeproj if needed, or open existing project
   ```

### Project Configuration

The project uses:
- **Language**: Swift 5.x
- **Framework**: SpriteKit
- **Minimum iOS**: 14.0
- **Devices**: iPhone & iPad (Universal)
- **Orientation**: Landscape only

---

## Code Organization

### Architecture Pattern

The game follows a **Component-Based Entity System** combined with **MVC pattern**:

- **Models**: Data structures (LevelData, SaveData, etc.)
- **Views**: SpriteKit scenes and UI elements
- **Controllers**: Managers (GameStateManager, SaveManager, etc.)
- **Entities**: Game objects (Player, Enemy, etc.)
- **Components**: Reusable behaviors (MovementComponent, JumpComponent, etc.)

### Directory Structure

```
Application/    # App lifecycle and setup
Scenes/         # All SpriteKit scenes
Entities/       # Game objects with physics
Components/     # Reusable behavior components
Managers/       # Singleton managers for core systems
UI/             # User interface elements
Models/         # Data models
Utils/          # Constants, extensions, helpers
```

---

## Core Systems

### 1. Game State Manager

**File**: `Managers/GameStateManager.swift`

Handles overall game flow and scene transitions.

```swift
// Usage
GameStateManager.shared.changeState(to: .playing)
GameStateManager.shared.transitionToGame(levelId: "W1-L1", from: currentScene)
```

**States**:
- `.mainMenu` - Main menu screen
- `.playing` - Active gameplay
- `.paused` - Game paused
- `.levelComplete` - Level finished
- `.gameOver` - Player died (no lives left)
- `.levelSelect` - Level selection screen
- `.settings` - Settings menu

### 2. Save Manager

**File**: `Managers/SaveManager.swift`

Manages all game progress and settings persistence.

```swift
// Save progress
SaveManager.shared.completeLevel("W1-L1", stars: 3, coins: 95, time: 120.5)

// Check unlock status
let isUnlocked = SaveManager.shared.isLevelUnlocked("W1-L2")

// Modify settings
SaveManager.shared.musicVolume = 0.7
```

**Saved Data**:
- Level completion and star ratings
- Coins collected per level
- Best completion times
- Unlocked characters
- Settings (volume, controls)
- Total play time

### 3. Audio Manager

**File**: `Managers/AudioManager.swift`

Centralized audio playback.

```swift
// Background music
AudioManager.shared.playMusicForWorld(1)
AudioManager.shared.playMenuMusic()

// Sound effects
AudioManager.shared.playJumpSound()
AudioManager.shared.playCoinSound()

// Volume control
AudioManager.shared.setMusicVolume(0.5)
AudioManager.shared.setSFXVolume(0.7)
```

### 4. Level Manager

**File**: `Managers/LevelManager.swift`

Loads and generates level data.

```swift
// Load a level
if let levelData = LevelManager.shared.loadLevel("W1-L1") {
    // Use level data to build the scene
}

// Get all levels for a world
let world1Levels = LevelManager.shared.getLevelsForWorld(1)

// Get next level
if let nextLevel = LevelManager.shared.getNextLevel(after: "W1-L5") {
    // Load next level
}
```

**Level Generation**:
- Levels are procedurally generated
- Generation parameters increase difficulty based on world and level number
- Can be replaced with JSON-based levels (see "Adding Levels" below)

---

## Adding New Content

### Adding a New Level

**Option 1: JSON-based Level (Recommended for production)**

1. Create level JSON file:
```json
{
  "id": "W4-L1",
  "worldId": 4,
  "levelNumber": 1,
  "name": "Level 1",
  "platforms": [
    {
      "position": {"x": 500, "y": 200},
      "size": {"width": 200, "height": 64},
      "type": "solid"
    }
  ],
  "enemies": [...],
  "collectibles": [...],
  "startPosition": {"x": 100, "y": 300},
  "finishPosition": {"x": 4500, "y": 300},
  "checkpoints": [...],
  "levelWidth": 5000,
  "levelHeight": 1500,
  "backgroundColor": "skyBlue"
}
```

2. Update `LevelManager.swift`:
```swift
private func loadLevelFromFile(_ levelId: String) -> LevelData? {
    guard let url = Bundle.main.url(forResource: levelId, withExtension: "json"),
          let data = try? Data(contentsOf: url),
          let levelData = try? JSONDecoder().decode(LevelData.self, from: data)
    else { return nil }

    return levelData
}
```

**Option 2: Modify Procedural Generation**

Edit `LevelManager.swift` → `generateLevel()` method to customize generation parameters.

### Adding a New World

1. **Update `WorldInfo`** in `Models/LevelData.swift`:
```swift
static let allWorlds: [WorldInfo] = [
    // ... existing worlds
    WorldInfo(id: 4, name: "Space Station", levelCount: 5,
              backgroundColor: "darkBlue", musicFile: "world4_music")
]
```

2. **Add background color** in `Constants.swift`:
```swift
struct LevelConstants {
    struct World4 {
        static let backgroundColor = SKColor(red: 0.1, green: 0.1, blue: 0.3, alpha: 1.0)
        static let levelCount = 5
    }
}
```

3. **Update scene background logic** in scenes to handle new world.

### Adding a New Enemy Type

1. **Add type** to `EnemyData.EnemyType` in `Models/LevelData.swift`:
```swift
enum EnemyType: String, Codable {
    case walker
    case flyer
    case spinner
    case jumper  // New type
}
```

2. **Implement behavior** in `Entities/Enemy.swift`:
```swift
switch enemyType {
case .jumper:
    updateJumperBehavior()
// ... other cases
}

private func updateJumperBehavior() {
    // Implement jumping enemy AI
}
```

3. **Configure visuals**:
```swift
switch type {
case .jumper:
    size = CGSize(width: 44, height: 52)
    color = SKColor.cyan
// ... other cases
}
```

### Adding a New Power-Up

1. **Add to `PowerUpType`** in `Models/GameSettings.swift`:
```swift
enum PowerUpType: String {
    case speed
    case jump
    case invincibility
    case shield  // New power-up
}
```

2. **Add to `CollectibleType`**:
```swift
enum CollectibleType: String, Codable {
    // ... existing types
    case powerUpShield
}
```

3. **Implement in `Player.swift`**:
```swift
func activatePowerUp(_ type: PowerUpType) {
    // ...
    switch type {
    case .shield:
        // Implement shield logic
        break
    // ... other cases
    }
}
```

### Adding a New Character

1. **Add to `CharacterType`** in `Models/GameSettings.swift`:
```swift
enum CharacterType: String {
    case ayden
    case amin
    case newCharacter  // New character

    var size: CGSize {
        switch self {
        case .newCharacter:
            return CGSize(width: 50, height: 70)
        // ... other cases
        }
    }
}
```

2. **Update unlock logic** in `SaveData.swift`:
```swift
// Unlock conditions
if worldNum == 2 && levelNum == 5 {
    if !unlockedCharacters.contains("newCharacter") {
        unlockedCharacters.append("newCharacter")
    }
}
```

3. **Add to character selection** in `SettingsScene.swift`.

---

## Best Practices

### Coding Standards

1. **Naming Conventions**
   - Classes: `PascalCase`
   - Functions/Variables: `camelCase`
   - Constants: `kConstantName` or use `struct`s

2. **Comments**
   - Use `// MARK: -` to organize code sections
   - Document complex algorithms
   - Explain "why" not "what"

3. **Code Organization**
```swift
class ExampleClass {
    // MARK: - Properties

    // MARK: - Initialization

    // MARK: - Lifecycle

    // MARK: - Public Methods

    // MARK: - Private Methods
}
```

### Memory Management

1. **Weak References**: Use `weak` for delegates and parent references
```swift
weak var gameScene: GameScene?
```

2. **Capture Lists**: Always use `[weak self]` in closures
```swift
button.onTap = { [weak self] in
    self?.handleTap()
}
```

3. **Remove Observers**: Clean up notifications
```swift
deinit {
    NotificationCenter.default.removeObserver(self)
}
```

### Performance

1. **Object Pooling**: Reuse objects instead of creating new ones
2. **Off-screen Culling**: Disable updates for invisible objects
3. **Texture Atlases**: Combine related sprites
4. **Limit Particles**: Don't create too many particle effects
5. **Profile Regularly**: Use Instruments to check performance

---

## Debugging

### Debug Flags

Enable debug features in `Constants.swift`:

```swift
#if DEBUG
struct Debug {
    static let showPhysicsBodies = true
    static let showFPS = true
    static let godMode = false
    static let unlockAllLevels = false
}
#endif
```

### Common Issues

**Issue**: Player falls through platforms
- **Solution**: Check physics categories and collision masks
- **Verify**: `PhysicsCategory.player` collides with `PhysicsCategory.platform`

**Issue**: Touch controls not responding
- **Solution**: Ensure `isUserInteractionEnabled = true` on nodes
- **Check**: Z-position layering (higher Z intercepts touches first)

**Issue**: Saves not persisting
- **Solution**: Call `SaveManager.shared.save()` explicitly
- **Verify**: Check `UserDefaults` in console

**Issue**: Audio not playing
- **Solution**: Check audio file names match constants
- **Verify**: Files are in the bundle

### Logging

Use strategic logging:

```swift
#if DEBUG
print("🎮 Game State: \(currentState)")
print("💰 Coins collected: \(coins)")
print("⚠️ Warning: \(message)")
print("❌ Error: \(error)")
#endif
```

### Xcode Debugging

1. **Breakpoints**: Set breakpoints in critical code
2. **LLDB**: Use LLDB commands in console
3. **View Debugging**: Inspect SpriteKit node hierarchy
4. **Instruments**: Profile performance, memory, battery

---

## Performance Optimization

### SpriteKit Optimization

1. **Texture Atlases**
   - Combine related sprites into atlases
   - Reduces draw calls significantly
   - Use `.atlas` folders in Assets.xcassets

2. **Node Count**
   - Keep total nodes under 1000
   - Remove off-screen nodes
   - Use object pooling

3. **Physics**
   - Limit physics bodies (fewer is better)
   - Use simple shapes (circles/rectangles)
   - Disable physics for static objects

4. **Actions**
   - Reuse SKAction instances
   - Remove completed actions
   - Use action keys for management

### Code Optimization

1. **Avoid in Update Loop**
   - Don't allocate new objects
   - Don't use complex calculations
   - Cache frequently used values

2. **Lazy Loading**
   - Load assets on demand
   - Unload unused assets
   - Preload critical assets

3. **Background Work**
   - Move heavy calculations off main thread
   - Use GCD for async operations

---

## Common Tasks

### Changing Player Physics

Edit `PhysicsConstants` in `Constants.swift`:

```swift
struct PhysicsConstants {
    static let jumpImpulse: CGFloat = 450.0  // Jump height
    static let moveSpeed: CGFloat = 200.0    // Movement speed
    static let gravity: CGFloat = -9.8       // Gravity strength
}
```

### Adjusting Difficulty

Modify `LevelManager.swift` → `generateLevel()`:

```swift
// More enemies for higher difficulty
let enemyCount = 10 + levelNum * 3  // Increase multiplier

// Fewer coins for higher challenge
let coinCount = 80 - levelNum * 5

// Faster enemies
let enemySpeed = PhysicsConstants.enemySpeed * (1 + CGFloat(levelNum) * 0.1)
```

### Adding Custom Sprites

1. Add PNG images to `Assets.xcassets`
2. Replace color-based sprites:

```swift
// Old (colored sprite)
let player = SKSpriteNode(color: .blue, size: size)

// New (texture sprite)
let texture = SKTexture(imageNamed: "player_idle_1")
let player = SKSpriteNode(texture: texture)
```

### Creating Animations

```swift
func createRunAnimation() -> SKAction {
    var textures: [SKTexture] = []
    for i in 1...8 {
        let texture = SKTexture(imageNamed: "player_run_\(i)")
        textures.append(texture)
    }

    let animation = SKAction.animate(with: textures, timePerFrame: 0.1)
    return SKAction.repeatForever(animation)
}

// Use animation
player.run(createRunAnimation(), withKey: "running")
```

### Implementing Level Editor (Future)

1. Create `LevelEditorScene.swift`
2. Add drag-and-drop for platforms
3. Serialize to JSON
4. Save to documents directory
5. Load custom levels

---

## Testing Checklist

### Before Commit

- [ ] Code compiles without warnings
- [ ] No force unwraps (`!`) in production code
- [ ] Memory leaks checked with Instruments
- [ ] All features tested on device
- [ ] Performance is 60 FPS
- [ ] Code formatted and commented

### Before Release

- [ ] All levels completable
- [ ] Save system works correctly
- [ ] Settings persist properly
- [ ] No crashes in normal gameplay
- [ ] Tested on iPhone and iPad
- [ ] Tested on iOS 14.0 minimum
- [ ] Battery usage acceptable
- [ ] App size under limit

---

## Additional Resources

### SpriteKit Documentation
- [Apple SpriteKit Guide](https://developer.apple.com/documentation/spritekit)
- [SpriteKit Best Practices](https://developer.apple.com/documentation/spritekit/optimizing_spritekit_performance)

### Swift Resources
- [Swift Programming Language](https://docs.swift.org/swift-book/)
- [Swift API Guidelines](https://swift.org/documentation/api-design-guidelines/)

### Game Development
- [Ray Wenderlich](https://www.raywenderlich.com/) - iOS game tutorials
- [Hacking with Swift](https://www.hackingwithswift.com/) - Swift tutorials

---

## Contact & Support

For development questions:
1. Check this guide and other docs
2. Review code comments
3. Search existing issues on GitHub
4. Create a new issue with details

---

**Happy Coding! 🚀**
