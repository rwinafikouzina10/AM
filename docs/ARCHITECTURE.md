# Technical Architecture Document
## Ayden Moussa and Amin's Adventure

---

## 1. Overview

This document outlines the technical architecture for the iOS 2D platformer game "Ayden Moussa and Amin's Adventure". The architecture follows the Model-View-Controller (MVC) pattern with additional game-specific patterns like Entity-Component System (ECS) principles and the State pattern for game state management.

---

## 2. Technology Stack

### 2.1 Core Technologies
- **Language:** Swift 5.x
- **Framework:** SpriteKit (Apple's 2D game framework)
- **Physics:** SpriteKit Physics Engine
- **UI Framework:** UIKit (menus), SpriteKit (in-game UI)
- **IDE:** Xcode 15+
- **Minimum iOS:** 14.0
- **Target Devices:** iPhone 8+, iPad (5th gen)+

### 2.2 Third-Party Dependencies
- None (keeping it pure Apple frameworks for simplicity and performance)

---

## 3. Architecture Pattern

### 3.1 High-Level Architecture

```
┌─────────────────────────────────────────────┐
│           Application Layer                 │
│  (AppDelegate, SceneDelegate, Launch)       │
└──────────────────┬──────────────────────────┘
                   │
┌──────────────────▼──────────────────────────┐
│         Game State Manager                  │
│  (Handles scene transitions, game state)    │
└──────────────────┬──────────────────────────┘
                   │
        ┌──────────┴──────────┐
        │                     │
┌───────▼────────┐   ┌───────▼────────┐
│  Menu Scenes   │   │  Game Scenes   │
│  - MainMenu    │   │  - GameScene   │
│  - LevelSelect │   │  - PauseScene  │
│  - Settings    │   │  - GameOver    │
└───────┬────────┘   └───────┬────────┘
        │                     │
        │            ┌────────▼────────┐
        │            │  Game Engine    │
        │            │  - Physics      │
        │            │  - Collision    │
        │            │  - Updates      │
        │            └────────┬────────┘
        │                     │
        │            ┌────────▼────────┐
        │            │  Game Objects   │
        │            │  - Player       │
        │            │  - Enemies      │
        │            │  - Platforms    │
        │            │  - Collectibles │
        │            └────────┬────────┘
        │                     │
        └─────────────────────┘
                   │
┌──────────────────▼──────────────────────────┐
│         Core Systems                        │
│  - SaveManager                              │
│  - AudioManager                             │
│  - InputManager                             │
│  - LevelManager                             │
└─────────────────────────────────────────────┘
```

### 3.2 Directory Structure

```
AydenAndAminsAdventure/
├── AydenAndAminsAdventure/
│   ├── Application/
│   │   ├── AppDelegate.swift
│   │   └── SceneDelegate.swift
│   ├── Scenes/
│   │   ├── GameScene.swift
│   │   ├── MainMenuScene.swift
│   │   ├── LevelSelectScene.swift
│   │   ├── PauseScene.swift
│   │   └── GameOverScene.swift
│   ├── Entities/
│   │   ├── Player.swift
│   │   ├── Enemy.swift
│   │   ├── Platform.swift
│   │   ├── Collectible.swift
│   │   └── PowerUp.swift
│   ├── Components/
│   │   ├── MovementComponent.swift
│   │   ├── JumpComponent.swift
│   │   ├── HealthComponent.swift
│   │   └── CollisionComponent.swift
│   ├── Managers/
│   │   ├── GameStateManager.swift
│   │   ├── LevelManager.swift
│   │   ├── AudioManager.swift
│   │   ├── SaveManager.swift
│   │   └── InputManager.swift
│   ├── UI/
│   │   ├── VirtualJoystick.swift
│   │   ├── JumpButton.swift
│   │   └── HUD.swift
│   ├── Utils/
│   │   ├── Constants.swift
│   │   ├── Extensions.swift
│   │   └── PhysicsCategories.swift
│   ├── Models/
│   │   ├── LevelData.swift
│   │   ├── GameSettings.swift
│   │   └── SaveData.swift
│   ├── Assets.xcassets/
│   │   ├── Characters/
│   │   ├── Enemies/
│   │   ├── Tiles/
│   │   ├── Collectibles/
│   │   └── UI/
│   └── Sounds/
│       ├── Music/
│       └── SFX/
├── Levels/
│   ├── World1/
│   ├── World2/
│   └── World3/
└── docs/
    ├── PRD.md
    ├── ARCHITECTURE.md
    └── README.md
```

---

## 4. Core Systems

### 4.1 Game State Manager

**Responsibility:** Manages overall game state and scene transitions

**Key Components:**
- Scene stack management
- State persistence
- Scene transitions with animations
- Global game state (paused, playing, game over, etc.)

**States:**
```swift
enum GameState {
    case mainMenu
    case playing
    case paused
    case gameOver
    case levelComplete
    case levelSelect
    case settings
}
```

### 4.2 Level Manager

**Responsibility:** Loads and manages level data

**Key Features:**
- Parse level data from JSON/plist files
- Instantiate platforms, enemies, collectibles based on level data
- Track level completion and star ratings
- Handle checkpoints

**Level Data Structure:**
```swift
struct LevelData: Codable {
    let id: String
    let worldId: Int
    let levelNumber: Int
    let name: String
    let platforms: [PlatformData]
    let enemies: [EnemyData]
    let collectibles: [CollectibleData]
    let startPosition: CGPoint
    let finishPosition: CGPoint
    let checkpoints: [CGPoint]
}
```

### 4.3 Audio Manager

**Responsibility:** Centralized audio playback and management

**Key Features:**
- Background music looping per world
- Sound effect playback with pooling
- Volume control (separate for music and SFX)
- Audio mixing (multiple SFX at once)
- Mute functionality

**Implementation:**
- Use `SKAudioNode` for background music
- Use `SKAction.playSoundFileNamed` for short SFX
- Preload common sounds for performance

### 4.4 Save Manager

**Responsibility:** Persist and load player progress

**Key Features:**
- Save game progress (levels unlocked, stars collected)
- Save settings (volume, control preferences)
- Auto-save on level completion
- Manual save option
- Cloud sync preparation (for future iCloud support)

**Storage:**
- Use `UserDefaults` for simple data
- Use `Codable` protocol for structured data
- JSON encoding for flexibility

**Save Data Structure:**
```swift
struct SaveData: Codable {
    var currentLevel: String
    var unlockedLevels: [String]
    var starsCollected: [String: Int] // levelId: stars
    var totalCoins: Int
    var settings: GameSettings
    var unlockedCharacters: [String]
}
```

### 4.5 Input Manager

**Responsibility:** Handle and abstract input methods

**Key Features:**
- Virtual joystick input
- Button input (jump, pause)
- Input abstraction for future controller support
- Gesture recognition
- Multi-touch handling

**Input Events:**
```swift
enum InputEvent {
    case moveLeft(strength: Float)
    case moveRight(strength: Float)
    case jump
    case releaseJump
    case pause
}
```

---

## 5. Entity System

### 5.1 Base Entity

All game objects inherit from a base `GameObject` class:

```swift
class GameObject: SKSpriteNode {
    var components: [Component] = []

    func update(deltaTime: TimeInterval) {
        components.forEach { $0.update(deltaTime: deltaTime) }
    }

    func addComponent(_ component: Component) {
        components.append(component)
        component.gameObject = self
    }

    func getComponent<T: Component>() -> T? {
        return components.first(where: { $0 is T }) as? T
    }
}
```

### 5.2 Component System

Components add specific behaviors to entities:

**MovementComponent:**
- Handles horizontal movement
- Applies acceleration and friction
- Max speed limits

**JumpComponent:**
- Manages jump mechanics
- Variable jump height
- Double jump logic
- Coyote time implementation

**HealthComponent:**
- Tracks current health/lives
- Damage handling
- Invincibility frames
- Death handling

**AIComponent:**
- Enemy behavior patterns
- Patrol logic
- State machine for enemy states

### 5.3 Player Entity

**Class:** `Player: GameObject`

**Properties:**
- `movementComponent: MovementComponent`
- `jumpComponent: JumpComponent`
- `healthComponent: HealthComponent`
- `animationController: AnimationController`
- `currentPowerUp: PowerUp?`

**Responsibilities:**
- Respond to input from InputManager
- Update animations based on state
- Handle collisions with enemies and collectibles
- Apply power-up effects

**Player States:**
```swift
enum PlayerState {
    case idle
    case running
    case jumping
    case falling
    case hurt
    case dead
}
```

### 5.4 Enemy Entity

**Base Class:** `Enemy: GameObject`

**Subclasses:**
- `WalkingEnemy`: Patrols platforms
- `FlyingEnemy`: Flies in patterns
- `SpinningEnemy`: Stationary hazard

**Properties:**
- `aiComponent: AIComponent`
- `health: Int`
- `speed: Float`
- `patrolRange: CGFloat`

### 5.5 Platform Entity

**Class:** `Platform: SKSpriteNode`

**Types:**
- Static platforms
- Moving platforms (with waypoints)
- Breakable platforms
- One-way platforms (can jump through from below)

**Properties:**
- `platformType: PlatformType`
- `waypoints: [CGPoint]` (for moving platforms)
- `moveSpeed: CGFloat`

### 5.6 Collectible Entity

**Class:** `Collectible: GameObject`

**Types:**
- Coins (scoring)
- Stars (main objective)
- Hearts (restore health)
- Power-up boxes

**Properties:**
- `collectibleType: CollectibleType`
- `scoreValue: Int`
- `animationAction: SKAction`

---

## 6. Physics System

### 6.1 Physics Categories

Using SpriteKit's physics system with bitmask categories:

```swift
struct PhysicsCategory {
    static let none: UInt32 = 0
    static let player: UInt32 = 0b1       // 1
    static let ground: UInt32 = 0b10      // 2
    static let enemy: UInt32 = 0b100      // 4
    static let collectible: UInt32 = 0b1000  // 8
    static let hazard: UInt32 = 0b10000   // 16
    static let enemyBarrier: UInt32 = 0b100000 // 32
}
```

### 6.2 Collision Handling

**Contact Delegate:** `GameScene` conforms to `SKPhysicsContactDelegate`

**Collision Scenarios:**
- Player vs Ground: Landing detection, friction
- Player vs Enemy: Damage or defeat enemy (based on contact point)
- Player vs Collectible: Pickup item
- Player vs Hazard: Take damage
- Enemy vs Barrier: Turn around

**Contact Detection:**
```swift
func didBegin(_ contact: SKPhysicsContact) {
    let collision = contact.bodyA.categoryBitMask | contact.bodyB.categoryBitMask

    if collision == PhysicsCategory.player | PhysicsCategory.enemy {
        handlePlayerEnemyCollision(contact)
    }
    // ... other collision handlers
}
```

### 6.3 Physics Configuration

- **Gravity:** `-9.8` (standard Earth-like gravity)
- **Player Mass:** `1.0`
- **Player Friction:** `0.2`
- **Player Restitution:** `0.0` (no bounce)
- **Fixed Update Rate:** 60 FPS

---

## 7. Scene Management

### 7.1 Scene Lifecycle

**SpriteKit Scene Lifecycle Methods:**
1. `init(size:)` - Scene initialization
2. `sceneDidLoad()` - Called once when scene is loaded
3. `didMove(to view:)` - Called when scene is presented
4. `update(_ currentTime:)` - Called every frame
5. `willMove(from view:)` - Called before scene is removed

### 7.2 GameScene

**Core Game Loop:**

```swift
override func update(_ currentTime: TimeInterval) {
    // Calculate delta time
    if lastUpdateTime == 0 {
        lastUpdateTime = currentTime
    }
    let deltaTime = currentTime - lastUpdateTime
    lastUpdateTime = currentTime

    // Update all game objects
    player.update(deltaTime: deltaTime)
    enemies.forEach { $0.update(deltaTime: deltaTime) }
    movingPlatforms.forEach { $0.update(deltaTime: deltaTime) }

    // Update camera
    cameraController.update()

    // Check win condition
    checkLevelCompletion()
}
```

**Responsibilities:**
- Initialize level from LevelData
- Manage game object lifecycle
- Handle physics collisions
- Update camera to follow player
- Trigger win/lose conditions
- Manage HUD updates

### 7.3 MainMenuScene

**Elements:**
- Animated title
- Character sprites (Ayden and Amin)
- Play button
- Level select button
- Settings button
- Help button

**Implementation:**
- Use `SKLabelNode` for buttons with touch handling
- Background with parallax scrolling effect
- Fade transitions to other scenes

### 7.4 Level Select Scene

**Features:**
- Grid of level buttons
- Show stars collected per level
- Lock/unlock indicators
- World tabs
- Back button

**Data Display:**
- Load from SaveManager
- Show 3-star rating per level
- Display total coins collected

### 7.5 Pause Scene

**Implementation:**
- Overlay on top of GameScene
- Semi-transparent background
- Resume, restart, settings, menu buttons
- Keep game state frozen

---

## 8. Camera System

### 8.1 Camera Controller

**Responsibilities:**
- Follow player with smooth interpolation
- Stay within level bounds
- Smooth movement (lerp interpolation)
- Zoom handling for different screen sizes

**Implementation:**
```swift
class CameraController {
    weak var camera: SKCameraNode?
    weak var target: SKNode?
    var bounds: CGRect

    func update() {
        guard let camera = camera, let target = target else { return }

        // Smooth follow
        let targetPosition = target.position
        let lerpFactor: CGFloat = 0.1
        let newX = camera.position.x + (targetPosition.x - camera.position.x) * lerpFactor
        let newY = camera.position.y + (targetPosition.y - camera.position.y) * lerpFactor

        // Clamp to bounds
        let clampedX = max(min(newX, bounds.maxX), bounds.minX)
        let clampedY = max(min(newY, bounds.maxY), bounds.minY)

        camera.position = CGPoint(x: clampedX, y: clampedY)
    }
}
```

---

## 9. UI System

### 9.1 HUD (Heads-Up Display)

**Elements:**
- Lives counter (heart icons)
- Coin counter
- Star counter for current level
- Pause button

**Implementation:**
- Use `SKSpriteNode` for icons
- Use `SKLabelNode` for numbers
- Attach to camera node (moves with camera)
- Update each frame based on game state

### 9.2 Virtual Controls

**Virtual Joystick:**
- Drag-based circular joystick
- Shows when touched
- Returns input vector (-1.0 to 1.0)
- Visual feedback (joystick handle moves)

**Jump Button:**
- Large circular button
- Press and hold for variable jump
- Visual feedback (scale animation)
- Position: bottom-right corner

**Implementation:**
- Custom `VirtualJoystick: SKNode` class
- Touch handling in GameScene
- Send input to Player via InputManager

---

## 10. Animation System

### 10.1 Character Animations

**Player Animations:**
- Idle (breathing animation, 4 frames)
- Run (8 frames, looping)
- Jump (3 frames: crouch, jump, air)
- Fall (2 frames)
- Hurt (3 frames, flash effect)
- Death (5 frames)

**Enemy Animations:**
- Walk (4-6 frames per enemy type)
- Defeated (3 frames + fade out)
- Spin (continuous rotation for spinners)

### 10.2 Animation Controller

```swift
class AnimationController {
    private var animations: [String: SKAction] = [:]
    weak var sprite: SKSpriteNode?

    func loadAnimation(named: String, frames: [SKTexture], timePerFrame: TimeInterval) {
        let animation = SKAction.animate(with: frames, timePerFrame: timePerFrame)
        animations[named] = SKAction.repeatForever(animation)
    }

    func play(animation: String) {
        sprite?.removeAllActions()
        if let action = animations[animation] {
            sprite?.run(action, withKey: "animation")
        }
    }
}
```

### 10.3 Particle Effects

**Effects:**
- Dust clouds when landing
- Sparkles when collecting coins/stars
- Power-up activation glow
- Enemy defeat poof

**Implementation:**
- Use `SKEmitterNode` for particle systems
- Preload particle files (.sks)
- Pool particle nodes for performance

---

## 11. Performance Optimization

### 11.1 Object Pooling

**Pooled Objects:**
- Coins
- Particle effects
- Enemies (when off-screen)
- Projectiles (if added)

**Implementation:**
```swift
class ObjectPool<T: SKNode> {
    private var available: [T] = []
    private let createObject: () -> T

    func get() -> T {
        if available.isEmpty {
            return createObject()
        }
        return available.removeFirst()
    }

    func release(_ object: T) {
        object.removeFromParent()
        available.append(object)
    }
}
```

### 11.2 Culling

**Off-Screen Culling:**
- Deactivate enemies/objects beyond camera view + buffer
- Reduce physics calculations for culled objects
- Don't update animations for invisible objects

**Implementation:**
- Check object distance from camera
- Disable physics body for far objects
- Pause animations

### 11.3 Texture Management

- Use texture atlases for reduced draw calls
- Compress textures appropriately
- Use mipmaps for scaled sprites
- Preload common textures at app launch

### 11.4 Memory Management

- Release unused assets when switching worlds
- Weak references where appropriate
- Avoid retain cycles in closures
- Profile with Instruments regularly

---

## 12. Data Flow

### 12.1 Game Start Flow

```
App Launch
    → AppDelegate
    → SceneDelegate
    → Load SaveManager (restore progress)
    → Load AudioManager (preload sounds)
    → Present MainMenuScene
```

### 12.2 Level Start Flow

```
User selects level
    → LevelSelectScene sends level ID to GameStateManager
    → GameStateManager loads level data via LevelManager
    → Transition to GameScene
    → GameScene.didMove(to:)
        → Initialize player at start position
        → Spawn platforms from level data
        → Spawn enemies from level data
        → Spawn collectibles from level data
        → Setup HUD
        → Setup camera
        → Begin game loop
```

### 12.3 Level Completion Flow

```
Player reaches finish
    → GameScene detects win condition
    → Pause game
    → Calculate stars earned
    → Save progress via SaveManager
    → Show LevelCompleteScene
        → Display stars, coins, score
        → Show next level button
    → User clicks Next
        → Load next level
```

---

## 13. Testing Strategy

### 13.1 Unit Testing

**Test Coverage:**
- SaveManager save/load functionality
- LevelManager data parsing
- Component logic (movement calculations)
- Input processing

**Tools:** XCTest framework

### 13.2 Integration Testing

**Test Scenarios:**
- Scene transitions
- Collision detection accuracy
- Power-up application and expiration
- Save/load game state persistence

### 13.3 Performance Testing

**Metrics:**
- Frame rate (target: 60 FPS)
- Memory usage
- Load times
- Battery usage

**Tools:**
- Xcode Instruments
- GPU Frame Capture
- Memory Graph Debugger

### 13.4 Playtesting

**Focus Areas:**
- Control responsiveness
- Difficulty curve
- Fun factor
- Visual clarity
- Audio balance

**Target Testers:**
- Children aged 6-12
- Parents
- Casual gamers

---

## 14. Build & Deployment

### 14.1 Build Configuration

**Debug Build:**
- Enable debug logging
- Show performance stats
- Enable level skip cheats

**Release Build:**
- Disable logging
- Optimize assets
- Strip debug symbols
- Enable bitcode

### 14.2 Asset Pipeline

1. Create/source art assets
2. Import to Assets.xcassets
3. Organize in folders by type
4. Use texture atlases for related sprites
5. Verify asset names match code references

### 14.3 Version Control

**Git Strategy:**
- Main branch: Stable releases
- Feature branches: New features
- Commit frequently with clear messages
- Tag releases (v1.0, v1.1, etc.)

### 14.4 App Store Preparation

**Requirements:**
- App icons (all sizes)
- Screenshots (iPhone, iPad)
- App description
- Privacy policy
- Age rating (target: 4+)
- Test on multiple devices

---

## 15. Code Standards

### 15.1 Swift Style Guide

- Follow Apple's Swift API Design Guidelines
- Use meaningful variable names
- Comment complex logic
- Use `// MARK:` for code organization
- Maximum line length: 120 characters

### 15.2 Naming Conventions

**Classes:** `PascalCase`
**Functions:** `camelCase`
**Constants:** `kConstantName` or `CONSTANT_NAME`
**Enums:** `PascalCase`
**Properties:** `camelCase`

### 15.3 Code Organization

```swift
class ExampleClass {
    // MARK: - Properties
    private var privateProperty: Type
    var publicProperty: Type

    // MARK: - Initialization
    init() { }

    // MARK: - Lifecycle
    func setup() { }
    func update() { }

    // MARK: - Public Methods
    func publicMethod() { }

    // MARK: - Private Methods
    private func privateMethod() { }
}
```

---

## 16. Security & Privacy

### 16.1 Data Security

- No personal information collected
- Local storage only (UserDefaults)
- No network calls (initially)
- No third-party analytics

### 16.2 Child Safety

- COPPA compliant
- No ads
- No in-app purchases
- No external links
- No social features

---

## 17. Extensibility

### 17.1 Future Additions

**Design Considerations:**
- Modular level system (easy to add worlds)
- Component-based entities (add new behaviors easily)
- Pluggable audio system (swap sound packs)
- Abstracted input (easy to add controller support)

### 17.2 Scriptable Objects

**Future Enhancement:**
- Define levels in JSON
- Define enemy patterns in data files
- Configure game balance via external files

---

## 18. Dependencies Diagram

```
GameScene
    ├── LevelManager (loads level data)
    ├── AudioManager (plays sounds)
    ├── InputManager (gets player input)
    ├── SaveManager (save progress)
    ├── Player
    │   ├── MovementComponent
    │   ├── JumpComponent
    │   ├── HealthComponent
    │   └── AnimationController
    ├── Enemies[]
    │   ├── AIComponent
    │   └── AnimationController
    ├── Platforms[]
    ├── Collectibles[]
    ├── HUD
    ├── VirtualJoystick
    └── CameraController
```

---

## 19. Conclusion

This architecture provides a solid foundation for building a polished, performant 2D platformer on iOS. The modular design allows for easy extension, the component system keeps code organized, and the clear separation of concerns ensures maintainability.

Key architectural strengths:
- **Separation of Concerns:** Each manager handles specific functionality
- **Modularity:** Components can be reused across entities
- **Scalability:** Easy to add new levels, enemies, and features
- **Performance:** Object pooling, culling, and optimized rendering
- **Maintainability:** Clear structure, well-documented code

The architecture is designed to be implemented incrementally, allowing for rapid prototyping and iterative development while maintaining code quality throughout.

---

**Document Version:** 1.0
**Last Updated:** 2025-11-18
**Author:** Claude (AI Development Assistant)
