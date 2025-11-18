# Product Requirements Document: Ayden Moussa and Amin's Adventure

## 1. Executive Summary

**Game Title:** Ayden Moussa and Amin's Adventure
**Platform:** iOS (iPhone and iPad)
**Genre:** 2D Platformer
**Target Audience:** Children (Ages 6-12) and families
**Development Framework:** SpriteKit (Swift)
**Art Style:** Colorful, child-friendly, Mario-inspired

### Vision Statement
Create a delightful, accessible 2D platformer that brings joy to children through the adventures of two brothers, Ayden Moussa and his little brother Amin, as they navigate colorful worlds filled with challenges, collectibles, and fun.

---

## 2. Game Overview

### 2.1 Core Concept
Players control Ayden Moussa, a brave young adventurer, as he journeys through various levels to collect stars and rescue his little brother Amin from obstacles. The game features classic platforming mechanics with modern mobile controls optimized for touch screens.

### 2.2 Key Features
- **Dual Character System:** Play as Ayden, with Amin appearing in cutscenes and as an unlockable character
- **Touch-Optimized Controls:** Virtual joystick and jump button designed for mobile
- **Multiple Worlds:** 3-4 themed worlds with 5 levels each
- **Progressive Difficulty:** Gentle learning curve suitable for children
- **Collectibles:** Stars, coins, and power-ups
- **Power-Ups:** Speed boost, jump boost, invincibility
- **Safe Content:** No violence, child-friendly obstacles
- **Save System:** Automatic progress saving
- **Achievements:** Unlockable rewards for completing challenges

### 2.3 Unique Selling Points
- Personalized characters (Ayden and Amin)
- Family-friendly cooperative storyline
- Optimized for both iPhone and iPad
- Beautiful, colorful art style
- Intuitive controls for young players

---

## 3. Gameplay Mechanics

### 3.1 Core Mechanics
1. **Movement**
   - Left/Right movement via virtual joystick or arrow buttons
   - Variable speed based on joystick tilt
   - Smooth acceleration and deceleration

2. **Jumping**
   - Single and double jump mechanics
   - Variable jump height based on button press duration
   - Coyote time (grace period after leaving platform)

3. **Collision Detection**
   - Platform collision
   - Enemy collision (bounce on top to defeat)
   - Collectible pickup
   - Hazard detection

4. **Lives System**
   - Start with 3 lives
   - Lose a life when hit by enemy or hazard
   - Extra lives from collectibles
   - Game over and restart option

### 3.2 Game Objects

#### Platforms
- **Solid Platforms:** Standard ground
- **Moving Platforms:** Horizontal and vertical movement
- **Breakable Blocks:** Break when jumped on from below
- **Floating Platforms:** Small platforms in the air

#### Enemies
- **Walkers:** Move back and forth on platforms
- **Flyers:** Flying enemies with simple patrol patterns
- **Spinners:** Stationary spinning obstacles
- All enemies defeated by jumping on top (except spinners)

#### Collectibles
- **Stars:** Main collectible (3 per level)
- **Coins:** Score points (50-100 per level)
- **Hearts:** Restore health/lives
- **Power-Up Boxes:** Contain temporary abilities

#### Power-Ups
- **Speed Boost:** Increases movement speed (10 seconds)
- **Jump Boost:** Increases jump height (10 seconds)
- **Invincibility Star:** Temporary invincibility (8 seconds)

---

## 4. Level Design

### 4.1 World Structure
**World 1: Sunny Gardens**
- Theme: Grass, flowers, bright daytime
- 5 levels of increasing difficulty
- Introduction to basic mechanics

**World 2: Candy Kingdom**
- Theme: Sweet treats, colorful candies
- Moving platforms introduced
- More aerial challenges

**World 3: Ocean Paradise**
- Theme: Beach, water, islands
- Water hazards (instant reset to checkpoint)
- Faster moving platforms

**World 4: Sky Castle** (Optional - stretch goal)
- Theme: Clouds, castles in the sky
- Combines all previous mechanics
- Boss level with unique challenge

### 4.2 Level Progression
- **Level 1-1:** Tutorial level with on-screen hints
- **Level 1-2 to 1-5:** Gradual difficulty increase
- Each level: 2-3 minutes completion time
- Checkpoints every 30-45 seconds of gameplay

### 4.3 Level Objectives
- **Primary:** Reach the end flag
- **Secondary:** Collect all 3 stars
- **Tertiary:** Collect all coins (optional)
- **Star Ratings:** 1-3 stars based on performance

---

## 5. User Interface

### 5.1 Main Menu
- Game title with animated characters
- **Play Button:** Continue/New Game
- **Levels Button:** Level selection screen
- **Settings Button:** Audio, controls customization
- **Help Button:** Tutorial and controls guide

### 5.2 In-Game HUD
- **Lives Counter:** Heart icons (top-left)
- **Score Display:** Coin count (top-right)
- **Star Counter:** Stars collected in current level
- **Pause Button:** Top-center
- **Virtual Controls:** Bottom-left (movement), bottom-right (jump)

### 5.3 Pause Menu
- Resume button
- Restart level
- Settings
- Return to main menu

### 5.4 Level Complete Screen
- Star rating display
- Score summary
- Coins collected
- "Next Level" button
- "Replay" button
- "Menu" button

### 5.5 Game Over Screen
- Encouraging message
- "Try Again" button
- "Menu" button

---

## 6. Art & Audio

### 6.1 Visual Style
- **Art Direction:** Bright, colorful, cartoon-style 2D
- **Color Palette:** Vibrant, high contrast for visibility
- **Character Design:** Simple, expressive, child-friendly
- **Animation:** Smooth 60 FPS animations
- **Effects:** Particle effects for jumps, collecting items

### 6.2 Audio Design
- **Background Music:** Cheerful, upbeat tracks per world
- **Sound Effects:**
  - Jump sound
  - Landing sound
  - Coin collection (satisfying chime)
  - Star collection (special sound)
  - Enemy defeat (playful boing)
  - Power-up activation
  - Victory fanfare
- **Volume Controls:** Separate music and SFX sliders

### 6.3 Asset Sources
- Free assets from: Kenney.nl, OpenGameArt.org
- Custom-designed character sprites for Ayden and Amin
- Procedurally created colored sprites as fallback

---

## 7. Technical Requirements

### 7.1 Platform Requirements
- **iOS Version:** iOS 14.0 or later
- **Devices:** iPhone 8 and newer, iPad (5th gen) and newer
- **Orientation:** Landscape mode
- **Screen Sizes:** Responsive layout for all iPhone and iPad sizes

### 7.2 Performance Targets
- **Frame Rate:** Solid 60 FPS
- **Load Times:** < 3 seconds per level
- **App Size:** < 200 MB
- **Memory Usage:** < 150 MB active memory

### 7.3 Technical Stack
- **Language:** Swift 5.x
- **Framework:** SpriteKit
- **IDE:** Xcode 15+
- **Asset Format:** PNG for sprites, M4A for audio
- **Data Persistence:** UserDefaults for save data

---

## 8. Controls

### 8.1 Touch Controls
**Virtual Joystick (Left Side)**
- Drag to move left/right
- Smooth analog movement

**Jump Button (Right Side)**
- Tap for jump
- Hold for higher jump
- Double-tap for double jump

**Alternative: Button Controls**
- Left/Right arrow buttons
- Jump button
- Switchable in settings

### 8.2 Pause
- Dedicated pause button in top-center
- Swipe down from top also pauses (optional)

---

## 9. Progression & Retention

### 9.1 Save System
- Auto-save after each level completion
- Save data includes:
  - Level progress (unlocked levels)
  - Stars collected per level
  - Total coins collected
  - Current character (if multiple unlocked)
  - Settings preferences

### 9.2 Unlock System
- **Levels:** Complete previous level to unlock next
- **Characters:**
  - Ayden: Default character
  - Amin: Unlock after completing World 1 (smaller sprite, same abilities)
- **Achievements:** Star-based milestones

### 9.3 Replayability
- Collect all stars in every level
- Speedrun mode (optional timer)
- Perfect runs (no damage taken)

---

## 10. Development Phases

### Phase 1: Foundation (Days 1-2)
- Project setup
- Core engine: physics, movement, jumping
- Basic platform collision
- Single test level

### Phase 2: Core Gameplay (Days 3-4)
- Enemy system
- Collectibles system
- Power-ups
- Lives/health system
- 3-5 complete levels

### Phase 3: Content Creation (Days 5-6)
- Complete World 1 (5 levels)
- Complete World 2 (5 levels)
- Complete World 3 (5 levels)
- Asset integration

### Phase 4: UI/UX (Days 7-8)
- Main menu
- Level selection
- HUD implementation
- Pause menu
- Game over and victory screens

### Phase 5: Polish & Audio (Days 9-10)
- Sound effects
- Background music
- Particle effects
- Animation polish
- Responsive design for all devices

### Phase 6: Testing & Optimization (Days 11-12)
- Gameplay testing
- Bug fixes
- Performance optimization
- Difficulty balancing
- Final polish

---

## 11. Success Metrics

### 11.1 Gameplay Metrics
- Players complete at least 5 levels
- Average session length: 10-15 minutes
- Level completion rate > 70%
- Replay rate for star collection > 30%

### 11.2 Quality Metrics
- Stable 60 FPS on target devices
- Zero critical bugs
- Intuitive controls (can be picked up without tutorial)
- Positive playtesting feedback

---

## 12. Risk Assessment

### 12.1 Technical Risks
| Risk | Impact | Mitigation |
|------|--------|------------|
| Performance issues on older devices | Medium | Regular testing, optimization passes |
| Touch control precision | High | Multiple control schemes, extensive testing |
| Asset licensing issues | Low | Use verified free resources, create custom |

### 12.2 Design Risks
| Risk | Impact | Mitigation |
|------|--------|------------|
| Difficulty too high for children | High | Playtesting with target age, adjustable difficulty |
| Repetitive gameplay | Medium | Varied level design, power-ups, multiple worlds |
| Not engaging enough | Medium | Colorful visuals, rewarding feedback, progression |

---

## 13. Future Enhancements (Post-Launch)

### 13.1 Potential Features
- Additional worlds (4-6)
- Multiplayer mode (local co-op)
- Character customization (hats, colors)
- Daily challenges
- Leaderboards
- iCloud save sync
- iPad multitasking support
- Accessibility options (color blind mode, simplified controls)

### 13.2 Content Updates
- Seasonal levels (holiday themes)
- New power-ups
- New enemy types
- Bonus challenge levels

---

## 14. Conclusion

Ayden Moussa and Amin's Adventure aims to deliver a polished, child-friendly platforming experience on iOS devices. By focusing on tight controls, progressive difficulty, and colorful presentation, the game will provide hours of entertainment for young players while being accessible and safe.

The development will follow established best practices, utilize proven frameworks (SpriteKit), and deliver a complete, bug-free experience ready for the App Store.

---

**Document Version:** 1.0
**Last Updated:** 2025-11-18
**Author:** Claude (AI Development Assistant)
**Status:** Approved - Ready for Development
