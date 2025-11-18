# Ayden Moussa and Amin's Adventure

A delightful 2D platformer game for iOS (iPhone and iPad) featuring two brothers on an exciting adventure!

![Platform](https://img.shields.io/badge/platform-iOS-lightgrey.svg)
![Swift](https://img.shields.io/badge/Swift-5.x-orange.svg)
![iOS](https://img.shields.io/badge/iOS-14.0+-blue.svg)
![License](https://img.shields.io/badge/license-MIT-green.svg)

---

## 🎮 About The Game

Join **Ayden Moussa** and his little brother **Amin** on a colorful adventure through multiple worlds! This child-friendly 2D platformer features:

- **Two playable characters**: Ayden (unlocked by default) and Amin (unlock after completing World 1)
- **15 unique levels** across 3 themed worlds
- **Collectibles**: Coins, stars, and hearts
- **Power-ups**: Speed boost, jump boost, and invincibility
- **Touch-optimized controls** designed for mobile devices
- **Progressive difficulty** suitable for children ages 6-12
- **Beautiful, colorful graphics** with smooth animations
- **Safe, family-friendly** content with no violence

---

## 🌟 Features

### Gameplay
- **Classic platforming mechanics**: Run, jump, and double jump
- **Enemy interactions**: Jump on enemies to defeat them
- **Multiple worlds**: Sunny Gardens, Candy Kingdom, and Ocean Paradise
- **Star rating system**: Earn up to 3 stars per level
- **Checkpoints**: Never lose too much progress
- **Power-ups**: Temporary abilities to help you through tough spots

### Technical
- **Built with SpriteKit**: Apple's powerful 2D game framework
- **60 FPS gameplay**: Smooth, responsive controls
- **Auto-save system**: Never lose your progress
- **iPad and iPhone support**: Optimized for all screen sizes
- **Landscape orientation**: Best gaming experience
- **Low battery usage**: Optimized for mobile devices

---

## 📱 System Requirements

- **Device**: iPhone 8 or newer, iPad (5th generation) or newer
- **iOS Version**: iOS 14.0 or later
- **Storage**: ~200 MB
- **Orientation**: Landscape mode only

---

## 🎯 How to Play

### Controls
- **Virtual Joystick** (left side): Move Ayden/Amin left and right
- **Jump Button** (right side):
  - Tap to jump
  - Hold for higher jump
  - Double-tap for double jump
- **Pause Button** (top center): Pause the game

### Objectives
1. **Reach the finish flag** at the end of each level
2. **Collect stars** (3 per level) for maximum rating
3. **Collect coins** to boost your score
4. **Avoid or defeat enemies** by jumping on them
5. **Find power-ups** to gain temporary abilities

### Scoring
- ⭐ **1 star**: Complete the level
- ⭐⭐ **2 stars**: Complete + collect all stars
- ⭐⭐⭐ **3 stars**: Complete + all stars + 80% of coins

---

## 🗺️ Worlds & Levels

### World 1: Sunny Gardens 🌻
A bright, cheerful world with grassy platforms and sunny skies. Perfect for learning the basics!
- 5 levels
- Introduction to core mechanics
- Gentle difficulty curve

### World 2: Candy Kingdom 🍭
A sweet world filled with colorful candy and treats!
- 5 levels
- Moving platforms introduced
- More aerial challenges

### World 3: Ocean Paradise 🌊
A beautiful beachside world with islands and water!
- 5 levels
- Faster-moving platforms
- Combines all previous mechanics

---

## 🎨 Characters

### Ayden Moussa (Blue)
The brave older brother and default character. Ayden is ready for adventure!
- **Unlocked**: By default
- **Size**: Medium
- **Color**: Blue

### Amin (Green)
Ayden's little brother. Smaller and just as adventurous!
- **Unlocked**: Complete World 1 (all 5 levels)
- **Size**: Slightly smaller (easier to navigate tight spaces)
- **Color**: Green

---

## 💎 Collectibles & Power-Ups

### Collectibles
- **🪙 Coins**: Increase your score (50-100 per level)
- **⭐ Stars**: Main objective, 3 per level
- **❤️ Hearts**: Restore one life

### Power-Ups
- **⚡ Speed Boost**: Move faster for 10 seconds
- **🦘 Jump Boost**: Jump higher for 10 seconds
- **✨ Invincibility**: Can't be hurt for 8 seconds

---

## 🎮 Game Modes

### Story Mode
Progress through all 15 levels across 3 worlds. Complete levels to unlock new ones!

### Level Select
Replay any unlocked level to improve your star rating and coin collection.

### Settings
- Adjust music and sound effects volume
- Choose your character (Ayden or Amin)
- Reset progress if desired

---

## 🏗️ Project Structure

```
AM/
├── AydenAndAminsAdventure/          # Main game code
│   ├── Application/                 # App lifecycle
│   │   ├── AppDelegate.swift
│   │   ├── SceneDelegate.swift
│   │   └── GameViewController.swift
│   ├── Scenes/                      # Game scenes
│   │   ├── GameScene.swift
│   │   ├── MainMenuScene.swift
│   │   ├── LevelSelectScene.swift
│   │   ├── PauseScene.swift
│   │   ├── LevelCompleteScene.swift
│   │   └── SettingsScene.swift
│   ├── Entities/                    # Game objects
│   │   ├── GameObject.swift
│   │   ├── Player.swift
│   │   ├── Enemy.swift
│   │   ├── Platform.swift
│   │   └── Collectible.swift
│   ├── Components/                  # Reusable behaviors
│   │   ├── Component.swift
│   │   ├── MovementComponent.swift
│   │   ├── JumpComponent.swift
│   │   └── HealthComponent.swift
│   ├── Managers/                    # Core systems
│   │   ├── GameStateManager.swift
│   │   ├── LevelManager.swift
│   │   ├── AudioManager.swift
│   │   └── SaveManager.swift
│   ├── UI/                         # User interface
│   │   ├── VirtualJoystick.swift
│   │   ├── JumpButton.swift
│   │   └── HUD.swift
│   ├── Models/                     # Data structures
│   │   ├── LevelData.swift
│   │   ├── SaveData.swift
│   │   └── GameSettings.swift
│   └── Utils/                      # Helpers
│       ├── Constants.swift
│       ├── PhysicsCategories.swift
│       └── Extensions.swift
├── docs/                           # Documentation
│   ├── PRD.md                      # Product Requirements
│   ├── ARCHITECTURE.md             # Technical Architecture
│   ├── DEVELOPMENT_GUIDE.md        # Development Guide
│   └── ASSET_GUIDE.md              # Asset Guidelines
└── README.md                       # This file
```

---

## 🛠️ Development

### Prerequisites
- macOS 12.0 or later
- Xcode 15.0 or later
- Swift 5.x
- iOS 14.0+ SDK

### Building the Project

1. **Clone the repository**
   ```bash
   git clone <repository-url>
   cd AM
   ```

2. **Open in Xcode**
   ```bash
   open AydenAndAminsAdventure/AydenAndAminsAdventure.xcodeproj
   ```

3. **Select your target device**
   - Choose iPhone or iPad simulator
   - Or connect a physical device

4. **Build and run**
   - Press `Cmd + R` or click the Run button
   - Game will launch in the simulator/device

### Running on Device

1. Connect your iPhone or iPad
2. Select your device from the target dropdown
3. You may need to:
   - Sign the app with your Apple Developer account
   - Trust the developer certificate on your device
4. Build and run

---

## 📚 Documentation

Comprehensive documentation is available in the `docs/` folder:

- **[PRD.md](docs/PRD.md)**: Complete product requirements and game design
- **[ARCHITECTURE.md](docs/ARCHITECTURE.md)**: Technical architecture and code organization
- **[DEVELOPMENT_GUIDE.md](docs/DEVELOPMENT_GUIDE.md)**: Guide for developers
- **[ASSET_GUIDE.md](docs/ASSET_GUIDE.md)**: Guidelines for creating and adding assets

---

## 🎨 Assets

The game currently uses procedurally generated colored sprites for simplicity and to avoid licensing issues. To add custom graphics:

1. See [ASSET_GUIDE.md](docs/ASSET_GUIDE.md) for specifications
2. Free asset sources:
   - [Kenney.nl](https://kenney.nl) - High-quality free game assets
   - [OpenGameArt.org](https://opengameart.org) - Community-contributed assets
   - [itch.io](https://itch.io/game-assets/free) - Free and paid assets

3. Replace colored sprites with custom artwork in `Assets.xcassets`

---

## 🎵 Audio

The game includes placeholder audio system. To add sounds:

1. Add audio files to the project (`.wav` or `.m4a` format)
2. Update audio file names in `AudioConstants` (Constants.swift)
3. Files will be automatically played at appropriate times

Recommended free audio sources:
- [Freesound.org](https://freesound.org) - Free sound effects
- [Incompetech](https://incompetech.com) - Royalty-free music
- [OpenGameArt.org](https://opengameart.org/art-search-advanced?keys=&field_art_type_tid%5B%5D=12) - Game music

---

## 🧪 Testing

### Manual Testing
1. Play through all 15 levels
2. Test on both iPhone and iPad
3. Test on different iOS versions (14.0+)
4. Verify save/load functionality
5. Check performance (should maintain 60 FPS)

### Test Checklist
- [ ] All levels completable
- [ ] Stars and coins collectible
- [ ] Power-ups work correctly
- [ ] Enemies behave properly
- [ ] UI responsive on all devices
- [ ] Save system preserves progress
- [ ] Character unlocking works
- [ ] Settings persist
- [ ] No crashes or freezes

---

## 🐛 Known Issues

Currently, this is a complete, functional game with no known critical issues. Minor improvements:

- Audio files are placeholders (add real audio for production)
- Graphics are colored sprites (add custom artwork for production)
- Additional levels could be added
- Multiplayer mode could be implemented

---

## 🔮 Future Enhancements

### Potential Features
- [ ] More worlds (4-6 total)
- [ ] Boss battles at world ends
- [ ] Multiplayer co-op mode
- [ ] Daily challenges
- [ ] Leaderboards (GameCenter)
- [ ] iCloud save sync
- [ ] Custom level editor
- [ ] Achievement system
- [ ] Character customization
- [ ] Seasonal/holiday themes

---

## 🤝 Contributing

This is a personal project, but suggestions and improvements are welcome!

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/AmazingFeature`)
3. Commit your changes (`git commit -m 'Add some AmazingFeature'`)
4. Push to the branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request

---

## 📄 License

This project is licensed under the MIT License - see the LICENSE file for details.

---

## 👏 Acknowledgments

- Built with **SpriteKit**, Apple's 2D game framework
- Inspired by classic platformers like Super Mario Bros
- Asset resource list from [HotpotDesign/Game-Assets-And-Resources](https://github.com/HotpotDesign/Game-Assets-And-Resources)
- Developed with ❤️ for Ayden Moussa and Amin

---

## 📞 Support

For questions, issues, or feedback:
- Open an issue on GitHub
- Check the documentation in the `docs/` folder
- Review the code comments for implementation details

---

## 🎉 Have Fun!

Most importantly, enjoy playing Ayden Moussa and Amin's Adventure! May your jumps be high and your coins be plentiful! 🎮✨

---

**Made with SpriteKit and Swift**
**Version 1.0**
