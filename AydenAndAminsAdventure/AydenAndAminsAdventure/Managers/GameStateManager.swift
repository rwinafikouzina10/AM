//
//  GameStateManager.swift
//  Ayden and Amin's Adventure
//
//  Manages overall game state and scene transitions
//

import Foundation
import SpriteKit

class GameStateManager {
    static let shared = GameStateManager()

    private(set) var currentState: GameState = .mainMenu
    weak var currentScene: SKScene?

    private init() {}

    // MARK: - State Management

    func changeState(to newState: GameState) {
        guard newState != currentState else { return }

        let oldState = currentState
        currentState = newState

        handleStateTransition(from: oldState, to: newState)

        // Post notification
        NotificationCenter.default.post(name: .gameStateChanged, object: newState)
    }

    private func handleStateTransition(from oldState: GameState, to newState: GameState) {
        #if DEBUG
        print("🎮 State transition: \(oldState) -> \(newState)")
        #endif

        switch newState {
        case .mainMenu:
            AudioManager.shared.playMenuMusic()
        case .playing:
            // Music handled by game scene based on world
            break
        case .paused:
            AudioManager.shared.pauseBackgroundMusic()
        case .gameOver:
            AudioManager.shared.playGameOverSound()
        case .levelComplete:
            AudioManager.shared.playVictorySound()
        default:
            break
        }

        // Resume music when unpausing
        if oldState == .paused && newState == .playing {
            AudioManager.shared.resumeBackgroundMusic()
        }
    }

    // MARK: - Scene Transitions

    func transitionToMainMenu(from scene: SKScene) {
        let mainMenuScene = MainMenuScene(size: scene.size)
        let transition = SKTransition.fade(withDuration: 0.5)
        scene.view?.presentScene(mainMenuScene, transition: transition)
        changeState(to: .mainMenu)
    }

    func transitionToGame(levelId: String, from scene: SKScene) {
        guard let levelData = LevelManager.shared.loadLevel(levelId) else {
            print("❌ Failed to load level: \(levelId)")
            return
        }

        let gameScene = GameScene(size: scene.size, levelData: levelData)
        let transition = SKTransition.fade(withDuration: 0.5)
        scene.view?.presentScene(gameScene, transition: transition)
        changeState(to: .playing)

        // Play music for world
        AudioManager.shared.playMusicForWorld(levelData.worldId)
    }

    func transitionToLevelSelect(from scene: SKScene) {
        let levelSelectScene = LevelSelectScene(size: scene.size)
        let transition = SKTransition.fade(withDuration: 0.5)
        scene.view?.presentScene(levelSelectScene, transition: transition)
        changeState(to: .levelSelect)
    }

    func restartCurrentLevel(from scene: SKScene) {
        guard let gameScene = scene as? GameScene else { return }
        let levelId = gameScene.levelData.id

        transitionToGame(levelId: levelId, from: scene)
    }

    // MARK: - Game Session

    private var sessionStartTime: Date?

    func startGameSession() {
        sessionStartTime = Date()
    }

    func endGameSession() {
        if let startTime = sessionStartTime {
            let playTime = Date().timeIntervalSince(startTime)
            SaveManager.shared.addPlayTime(playTime)
            sessionStartTime = nil
        }
    }
}
