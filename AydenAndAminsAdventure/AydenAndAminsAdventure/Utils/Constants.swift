//
//  Constants.swift
//  Ayden and Amin's Adventure
//
//  Game-wide constants and configuration values
//

import Foundation
import CoreGraphics
import SpriteKit

// MARK: - Physics Constants

struct PhysicsConstants {
    static let gravity: CGFloat = -9.8
    static let playerMass: CGFloat = 1.0
    static let playerFriction: CGFloat = 0.2
    static let playerRestitution: CGFloat = 0.0

    static let jumpImpulse: CGFloat = 450.0
    static let doubleJumpImpulse: CGFloat = 400.0
    static let moveSpeed: CGFloat = 200.0
    static let maxVelocityX: CGFloat = 250.0
    static let maxVelocityY: CGFloat = 600.0

    static let enemySpeed: CGFloat = 80.0
    static let movingPlatformSpeed: CGFloat = 100.0
}

// MARK: - Game Constants

struct GameConstants {
    static let playerStartingLives = 3
    static let powerUpDuration: TimeInterval = 10.0
    static let invincibilityDuration: TimeInterval = 8.0
    static let respawnDelay: TimeInterval = 1.5
    static let coyoteTime: TimeInterval = 0.15
    static let jumpBufferTime: TimeInterval = 0.1

    static let coinsPerLevel = 100
    static let starsPerLevel = 3

    static let targetFrameRate = 60
    static let maxDeltaTime: TimeInterval = 0.1
}

// MARK: - Z-Position Constants

struct ZPosition {
    static let background: CGFloat = -100
    static let backgroundDecoration: CGFloat = -50
    static let platforms: CGFloat = 0
    static let collectibles: CGFloat = 10
    static let enemies: CGFloat = 20
    static let player: CGFloat = 30
    static let particles: CGFloat = 40
    static let hud: CGFloat = 100
    static let pauseOverlay: CGFloat = 200
}

// MARK: - Animation Constants

struct AnimationConstants {
    static let idleFrameCount = 4
    static let runFrameCount = 8
    static let jumpFrameCount = 3
    static let hurtFrameCount = 3
    static let deathFrameCount = 5

    static let idleFrameDuration: TimeInterval = 0.15
    static let runFrameDuration: TimeInterval = 0.1
    static let jumpFrameDuration: TimeInterval = 0.1

    static let coinRotationDuration: TimeInterval = 0.8
    static let starPulseDuration: TimeInterval = 1.0
}

// MARK: - UI Constants

struct UIConstants {
    static let joystickRadius: CGFloat = 60.0
    static let joystickHandleRadius: CGFloat = 30.0
    static let jumpButtonRadius: CGFloat = 50.0

    static let buttonMargin: CGFloat = 40.0
    static let hudMargin: CGFloat = 30.0

    static let menuButtonHeight: CGFloat = 60.0
    static let menuButtonWidth: CGFloat = 200.0
}

// MARK: - Color Constants

struct Colors {
    static let primaryBlue = SKColor(red: 0.2, green: 0.6, blue: 1.0, alpha: 1.0)
    static let primaryGreen = SKColor(red: 0.2, green: 0.8, blue: 0.3, alpha: 1.0)
    static let warningRed = SKColor(red: 1.0, green: 0.2, blue: 0.2, alpha: 1.0)
    static let coinGold = SKColor(red: 1.0, green: 0.84, blue: 0.0, alpha: 1.0)
    static let starYellow = SKColor(red: 1.0, green: 0.95, blue: 0.2, alpha: 1.0)

    static let joystickBase = SKColor(white: 0.3, alpha: 0.5)
    static let joystickHandle = SKColor(white: 0.5, alpha: 0.7)
    static let jumpButton = SKColor(red: 0.2, green: 0.8, blue: 0.3, alpha: 0.6)

    static let hudBackground = SKColor(white: 0.0, alpha: 0.3)
    static let pauseOverlay = SKColor(white: 0.0, alpha: 0.7)
}

// MARK: - Level Constants

struct LevelConstants {
    static let tileSize: CGFloat = 64.0
    static let checkpointDistance: CGFloat = 1000.0

    struct World1 {
        static let backgroundColor = SKColor(red: 0.53, green: 0.81, blue: 0.92, alpha: 1.0) // Sky blue
        static let levelCount = 5
    }

    struct World2 {
        static let backgroundColor = SKColor(red: 1.0, green: 0.75, blue: 0.8, alpha: 1.0) // Pink
        static let levelCount = 5
    }

    struct World3 {
        static let backgroundColor = SKColor(red: 0.68, green: 0.85, blue: 0.90, alpha: 1.0) // Light blue
        static let levelCount = 5
    }
}

// MARK: - Audio Constants

struct AudioConstants {
    // Music files
    static let menuMusic = "menu_music"
    static let world1Music = "world1_music"
    static let world2Music = "world2_music"
    static let world3Music = "world3_music"

    // Sound effect files
    static let jumpSound = "jump.wav"
    static let landSound = "land.wav"
    static let coinSound = "coin.wav"
    static let starSound = "star.wav"
    static let powerUpSound = "powerup.wav"
    static let hurtSound = "hurt.wav"
    static let enemyDefeatSound = "enemy_defeat.wav"
    static let victorySound = "victory.wav"
    static let gameOverSound = "gameover.wav"
    static let buttonSound = "button.wav"

    static let defaultMusicVolume: Float = 0.5
    static let defaultSFXVolume: Float = 0.7
}

// MARK: - Save Keys

struct SaveKeys {
    static let saveData = "game_save_data"
    static let musicVolume = "music_volume"
    static let sfxVolume = "sfx_volume"
    static let controlType = "control_type"
    static let highScore = "high_score"
}

// MARK: - Notification Names

extension Notification.Name {
    static let playerDied = Notification.Name("playerDied")
    static let levelCompleted = Notification.Name("levelCompleted")
    static let coinCollected = Notification.Name("coinCollected")
    static let starCollected = Notification.Name("starCollected")
    static let powerUpActivated = Notification.Name("powerUpActivated")
    static let gameStateChanged = Notification.Name("gameStateChanged")
}

// MARK: - Screen Size Helpers

struct ScreenSize {
    static var width: CGFloat {
        return UIScreen.main.bounds.width
    }

    static var height: CGFloat {
        return UIScreen.main.bounds.height
    }

    static var maxDimension: CGFloat {
        return max(width, height)
    }

    static var minDimension: CGFloat {
        return min(width, height)
    }

    static var isIPad: Bool {
        return UIDevice.current.userInterfaceIdiom == .pad
    }

    static var isIPhone: Bool {
        return UIDevice.current.userInterfaceIdiom == .phone
    }
}
