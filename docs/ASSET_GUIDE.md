# Asset Guide
## Ayden Moussa and Amin's Adventure

This guide provides specifications and guidelines for creating and adding game assets.

---

## Table of Contents

1. [Overview](#overview)
2. [Sprite Specifications](#sprite-specifications)
3. [Creating Character Sprites](#creating-character-sprites)
4. [Creating Environment Art](#creating-environment-art)
5. [Audio Assets](#audio-assets)
6. [Asset Organization](#asset-organization)
7. [Free Asset Resources](#free-asset-resources)
8. [Import Process](#import-process)

---

## Overview

The game currently uses **colored rectangular sprites** as placeholders. This guide will help you create or source proper artwork to replace them.

### Art Style

- **Genre**: Cartoon/Child-friendly
- **Color Palette**: Bright, vibrant colors
- **Style**: Simple, clean, readable
- **Inspiration**: Mario, Sonic, Rayman
- **Target Audience**: Children 6-12 years old

### Technical Requirements

- **Format**: PNG (with transparency)
- **Color Space**: sRGB
- **Bit Depth**: 24-bit (or 32-bit with alpha)
- **Compression**: Lossless PNG compression

---

## Sprite Specifications

### Character Sprites

#### Ayden (Main Character)
- **Base Size**: 48x64 pixels
- **Color Theme**: Blue
- **Animations Needed**:
  - Idle: 4 frames
  - Run: 8 frames
  - Jump: 3 frames (crouch, air, peak)
  - Fall: 2 frames
  - Hurt: 3 frames
  - Death: 5 frames

**File Naming Convention**:
```
ayden_idle_1.png
ayden_idle_2.png
ayden_run_1.png
ayden_run_2.png
ayden_jump_1.png
...
```

#### Amin (Unlockable Character)
- **Base Size**: 40x56 pixels (smaller than Ayden)
- **Color Theme**: Green
- **Animations**: Same as Ayden but scaled smaller

### Enemy Sprites

#### Walking Enemy
- **Size**: 48x48 pixels
- **Color**: Red/Orange
- **Animations**: Walk (4-6 frames)
- **Example**: Goomba-style enemy

#### Flying Enemy
- **Size**: 40x40 pixels
- **Color**: Purple
- **Animations**: Fly (4 frames), wings flapping

#### Spinning Enemy
- **Size**: 32x32 pixels
- **Color**: Orange
- **Animations**: Continuous rotation (4-8 frames)

### Platform Tiles

#### Ground Tile
- **Size**: 64x64 pixels
- **Type**: Tileable (edges must match)
- **Variations**: 3-5 different tiles for variety

#### Floating Platform
- **Size**: 128x64 pixels (or multiples of 64)
- **Type**: Standalone
- **Variations**: Normal, moving, breakable

### Collectibles

#### Coin
- **Size**: 24x24 pixels
- **Frames**: 4-8 rotation frames
- **Color**: Gold/Yellow
- **Effect**: Sparkle optional

#### Star
- **Size**: 32x32 pixels
- **Frames**: 4 frames for pulse animation
- **Color**: Bright yellow/white

#### Heart
- **Size**: 28x28 pixels
- **Frames**: 2-4 frames for gentle pulse
- **Color**: Red/Pink

#### Power-Up Box
- **Size**: 32x32 pixels
- **Types**: 3 different colors (speed/jump/invincibility)
- **Effect**: Glow or sparkle

### UI Elements

#### Buttons
- **Size**: 200x60 pixels (scalable)
- **States**: Normal, Pressed
- **Style**: Rounded corners, bright colors

#### HUD Icons
- **Heart Icon**: 30x30 pixels
- **Coin Icon**: 24x24 pixels
- **Star Icon**: 24x24 pixels

---

## Creating Character Sprites

### Animation Guidelines

#### Frame Rate
- **Idle**: 6-8 FPS (slower, calming)
- **Run**: 10-12 FPS (faster, energetic)
- **Jump**: Frame-based (not time-based)

#### Movement Principles
1. **Squash and Stretch**: Add life to movements
2. **Anticipation**: Crouch before jump
3. **Follow Through**: Hair/clothes should trail
4. **Overlapping Action**: Different body parts move at different rates

#### Character Personality
- **Ayden**: Confident, brave, determined
- **Amin**: Playful, energetic, curious

### Color Palette

#### Ayden
- **Primary**: Blue (#3399FF)
- **Secondary**: White (#FFFFFF)
- **Accent**: Yellow (#FFD700)
- **Skin**: Light tan (#FFCC99)

#### Amin
- **Primary**: Green (#33CC33)
- **Secondary**: White (#FFFFFF)
- **Accent**: Orange (#FF9933)
- **Skin**: Light tan (#FFCC99)

### Sprite Sheet Layout

Organize frames in a grid:

```
[Idle 1] [Idle 2] [Idle 3] [Idle 4]
[Run  1] [Run  2] [Run  3] [Run  4] [Run  5] [Run  6] [Run  7] [Run  8]
[Jump 1] [Jump 2] [Jump 3]
[Fall 1] [Fall 2]
[Hurt 1] [Hurt 2] [Hurt 3]
[Death1] [Death2] [Death3] [Death4] [Death5]
```

---

## Creating Environment Art

### Platform Tiles

#### Solid Ground
- **Tileable**: Edges must seamlessly connect
- **Top Surface**: Slightly different color/texture
- **Variations**: Create 3-5 variations to break repetition

#### Floating Platforms
- **Shadow**: Add subtle shadow underneath
- **Edge Detail**: Make edges visually distinct
- **Thickness**: 64 pixels high minimum for visibility

### Background Layers

#### World 1: Sunny Gardens
- **Sky**: Light blue gradient (#87CEEB → #B0E0E6)
- **Clouds**: White, fluffy, parallax scrolling
- **Ground**: Green grass texture
- **Decorations**: Flowers, bushes, trees (background layer)

#### World 2: Candy Kingdom
- **Sky**: Pink gradient (#FFB6C1 → #FFC0CB)
- **Clouds**: Cotton candy style
- **Ground**: Candy-themed tiles
- **Decorations**: Lollipops, candy canes, gumdrops

#### World 3: Ocean Paradise
- **Sky**: Ocean blue gradient (#87CEEB → #B0E0E6)
- **Background**: Islands, palm trees
- **Ground**: Sand and wooden platforms
- **Decorations**: Shells, starfish, waves

---

## Audio Assets

### Sound Effects

#### Required Formats
- **Format**: WAV (uncompressed) or M4A (compressed)
- **Sample Rate**: 44.1 kHz or 48 kHz
- **Bit Depth**: 16-bit
- **Channels**: Mono (for SFX), Stereo (for music)

#### Sound List

| Sound | Duration | Notes |
|-------|----------|-------|
| Jump | 0.1-0.2s | Upward pitch, bouncy |
| Land | 0.1s | Short thud |
| Coin Collect | 0.2s | Cheerful chime |
| Star Collect | 0.3s | Special fanfare |
| Power-Up | 0.5s | Magical sound |
| Hurt | 0.3s | Not scary, mild "oof" |
| Enemy Defeat | 0.3s | Satisfying boing |
| Victory | 2-3s | Celebratory fanfare |
| Game Over | 2s | Encouraging (not sad) |
| Button Click | 0.1s | Subtle click |

### Music

#### Required Formats
- **Format**: M4A (AAC encoded)
- **Bitrate**: 128-192 kbps
- **Loop**: Must loop seamlessly
- **Length**: 60-120 seconds

#### Music Themes

| Track | Mood | BPM | Instruments |
|-------|------|-----|-------------|
| Main Menu | Welcoming, fun | 120-140 | Piano, xylophone, light drums |
| World 1 | Happy, adventurous | 130-150 | Flute, guitar, percussion |
| World 2 | Sweet, playful | 140-160 | Bells, synth, bouncy bass |
| World 3 | Relaxed, tropical | 110-130 | Steel drum, marimba, waves |

---

## Asset Organization

### Directory Structure

```
Assets.xcassets/
├── Characters/
│   ├── Ayden/
│   │   ├── ayden_idle_1.png
│   │   ├── ayden_idle_2.png
│   │   ├── ayden_run_1.png
│   │   └── ...
│   └── Amin/
│       └── ...
├── Enemies/
│   ├── walker_1.png
│   ├── walker_2.png
│   ├── flyer_1.png
│   └── ...
├── Tiles/
│   ├── ground_1.png
│   ├── ground_2.png
│   ├── platform_1.png
│   └── ...
├── Collectibles/
│   ├── coin_1.png
│   ├── star_1.png
│   ├── heart.png
│   └── ...
├── UI/
│   ├── button_normal.png
│   ├── button_pressed.png
│   ├── heart_icon.png
│   └── ...
└── Backgrounds/
    ├── world1_sky.png
    ├── world2_sky.png
    └── ...

Sounds/
├── SFX/
│   ├── jump.wav
│   ├── coin.wav
│   ├── star.wav
│   └── ...
└── Music/
    ├── menu_music.m4a
    ├── world1_music.m4a
    ├── world2_music.m4a
    └── world3_music.m4a
```

### Naming Conventions

- **Lowercase**: Use lowercase with underscores
- **Descriptive**: Name clearly describes content
- **Numbered**: Frames numbered sequentially (1-based)
- **No Spaces**: Use underscores instead of spaces

**Good**: `ayden_run_5.png`, `coin_collect.wav`
**Bad**: `AydenRun5.png`, `Coin Collect.wav`

---

## Free Asset Resources

### Graphics

#### Recommended Sources

1. **[Kenney.nl](https://kenney.nl)**
   - **Pros**: High quality, free, CC0 license
   - **Best For**: Platformer assets, UI elements
   - **Packs to Check**: "Platformer Pack", "Jumper Pack"

2. **[OpenGameArt.org](https://opengameart.org)**
   - **Pros**: Community-driven, variety of styles
   - **Best For**: Characters, tiles, backgrounds
   - **Search**: "platformer", "2d character", "tiles"

3. **[Itch.io Game Assets](https://itch.io/game-assets/free)**
   - **Pros**: Indie artists, unique styles
   - **Best For**: Custom character sprites
   - **Note**: Check individual licenses

4. **[Craftpix](https://craftpix.net/freebies/)**
   - **Pros**: Professional quality freebies
   - **Best For**: Complete asset packs
   - **Note**: Some require attribution

### Audio

#### Sound Effects

1. **[Freesound.org](https://freesound.org)**
   - **Pros**: Huge library, community
   - **License**: Various (check each)
   - **Search**: "jump", "coin", "collect"

2. **[Zapsplat](https://www.zapsplat.com)**
   - **Pros**: Professional quality
   - **License**: Free with attribution
   - **Best For**: Game UI sounds

3. **[Kenney.nl](https://kenney.nl/assets/category:Audio)**
   - **Pros**: Game-focused, CC0
   - **Best For**: Game sound effects

#### Music

1. **[Incompetech](https://incompetech.com/music/)**
   - **Pros**: Royalty-free, searchable by mood
   - **License**: Free with attribution
   - **Best For**: Background music

2. **[Purple Planet Music](https://www.purple-planet.com)**
   - **Pros**: Free for indie games
   - **Best For**: Instrumental game music

3. **[Bensound](https://www.bensound.com)**
   - **Pros**: High quality, loops available
   - **License**: Free with attribution

---

## Import Process

### Importing Graphics

#### Step 1: Prepare Assets
1. Ensure all sprites are PNG format
2. Trim transparent edges (optional)
3. Verify dimensions match specifications
4. Name files according to conventions

#### Step 2: Add to Xcode
1. Open `Assets.xcassets` in Xcode
2. Right-click → New Folder
3. Name folder appropriately (e.g., "Ayden")
4. Drag PNG files into folder
5. Set rendering mode (if needed)

#### Step 3: Use in Code
```swift
// Load single texture
let texture = SKTexture(imageNamed: "ayden_idle_1")

// Load animation frames
var textures: [SKTexture] = []
for i in 1...8 {
    let texture = SKTexture(imageNamed: "ayden_run_\(i)")
    textures.append(texture)
}
```

### Importing Audio

#### Step 1: Prepare Audio
1. Convert to WAV or M4A
2. Verify sample rate and bit depth
3. Test loops for seamless playback
4. Name files matching `AudioConstants`

#### Step 2: Add to Project
1. In Xcode: File → Add Files to Project
2. Navigate to audio files
3. Check "Copy items if needed"
4. Add to target

#### Step 3: Update Constants
```swift
// In Constants.swift
struct AudioConstants {
    static let jumpSound = "jump.wav"
    static let world1Music = "world1_music.m4a"
    // ... etc
}
```

### Creating Texture Atlases

For better performance, combine related sprites into atlases:

1. In `Assets.xcassets`, create a folder with `.atlas` extension
2. Name it like "Player.spriteatlas"
3. Add all player sprites to this folder
4. Xcode automatically creates a texture atlas at build time

**Benefits**:
- Reduces draw calls
- Improves rendering performance
- Better memory usage

---

## Quality Checklist

Before finalizing assets:

### Graphics
- [ ] Correct dimensions for each sprite type
- [ ] PNG format with transparency
- [ ] No jagged edges (anti-aliased properly)
- [ ] Consistent art style across all assets
- [ ] Proper color palette
- [ ] Animations are smooth
- [ ] Files named correctly

### Audio
- [ ] Correct format (WAV/M4A)
- [ ] Proper sample rate
- [ ] No clipping or distortion
- [ ] Volume levels consistent
- [ ] Music loops seamlessly
- [ ] Sound effects are appropriate length
- [ ] Files named matching constants

### Organization
- [ ] Proper folder structure
- [ ] Consistent naming convention
- [ ] No duplicate files
- [ ] All assets properly licensed
- [ ] Attribution documented (if required)

---

## License Compliance

### Creative Commons (CC)

- **CC0**: Public domain, no attribution needed
- **CC BY**: Attribution required
- **CC BY-SA**: Attribution + Share-alike
- **CC BY-NC**: Attribution + Non-commercial only

### Best Practices

1. **Track Sources**: Keep a list of where each asset came from
2. **Read Licenses**: Always check asset license before use
3. **Attribute Properly**: Give credit where required
4. **Commercial Use**: Verify license allows commercial use (if applicable)

### Attribution Template

If attribution is required, add to your app's credits:

```
CREDITS

Graphics:
- Character sprites by [Artist Name] (CC BY 4.0)
- Tile set from Kenney.nl (CC0)

Audio:
- Music by [Composer] from Incompetech (CC BY 3.0)
- Sound effects from Freesound.org (CC0)
```

---

## Custom Asset Commission

If creating your own assets, consider:

### Hiring an Artist

**Where to Find**:
- [Fiverr](https://fiverr.com) - Affordable freelancers
- [Upwork](https://upwork.com) - Professional freelancers
- [ArtStation](https://artstation.com) - Professional game artists
- [Twitter/X](https://twitter.com) - Search #pixelart #gamedev

**What to Provide**:
- This asset guide
- Art style references
- Color palettes
- Size specifications
- Animation frame counts
- Budget and timeline

### Creating Your Own

**Tools**:
- **Pixel Art**: Aseprite, Pixaki (iPad), Piskel
- **Vector**: Adobe Illustrator, Inkscape
- **General**: Photoshop, GIMP, Procreate

**Learning Resources**:
- [Pixel Art Tutorial](https://blog.studiominiboss.com/pixelart) by MiniBoss
- [Game Art 2D](https://www.gameart2d.com/freebies.html) - Tutorials + freebies
- YouTube: Search "pixel art tutorial" or "game sprite animation"

---

## Conclusion

This guide provides everything needed to create or source high-quality assets for the game. Start with free assets to get a feel for the style, then consider custom art for a unique look.

**Remember**: Consistency is key! Keep the art style, color palette, and quality consistent across all assets.

**Good luck with your asset creation! 🎨**
