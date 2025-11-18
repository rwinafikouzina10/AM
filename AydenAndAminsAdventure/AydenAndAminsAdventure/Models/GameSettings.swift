//
//  GameSettings.swift
//  Ayden and Amin's Adventure
//
//  Game settings and preferences
//

import Foundation

// MARK: - Game Settings

struct GameSettings: Codable {
    var musicVolume: Float
    var sfxVolume: Float
    var controlType: ControlType
    var selectedCharacter: String
    var showFPS: Bool
    var hapticFeedback: Bool

    init() {
        self.musicVolume = AudioConstants.defaultMusicVolume
        self.sfxVolume = AudioConstants.defaultSFXVolume
        self.controlType = .joystick
        self.selectedCharacter = "ayden"
        self.showFPS = false
        self.hapticFeedback = true
    }

    enum ControlType: String, Codable {
        case joystick
        case buttons
    }
}

// MARK: - Game State

enum GameState {
    case mainMenu
    case playing
    case paused
    case gameOver
    case levelComplete
    case levelSelect
    case settings
}

// MARK: - Player Character Type

enum CharacterType: String {
    case ayden
    case amin

    var displayName: String {
        switch self {
        case .ayden:
            return "Ayden Moussa"
        case .amin:
            return "Amin"
        }
    }

    var size: CGSize {
        switch self {
        case .ayden:
            return CGSize(width: 48, height: 64)
        case .amin:
            return CGSize(width: 40, height: 56)  // Smaller for little brother
        }
    }
}

// MARK: - Power Up Type

enum PowerUpType: String {
    case speed
    case jump
    case invincibility

    var duration: TimeInterval {
        switch self {
        case .speed, .jump:
            return GameConstants.powerUpDuration
        case .invincibility:
            return GameConstants.invincibilityDuration
        }
    }

    var displayName: String {
        switch self {
        case .speed:
            return "Speed Boost"
        case .jump:
            return "Jump Boost"
        case .invincibility:
            return "Invincibility"
        }
    }
}
