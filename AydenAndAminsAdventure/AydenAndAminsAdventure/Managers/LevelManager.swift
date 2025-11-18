//
//  LevelManager.swift
//  Ayden and Amin's Adventure
//
//  Manages level data loading and generation
//

import Foundation
import CoreGraphics
import SpriteKit

class LevelManager {
    static let shared = LevelManager()

    private init() {}

    // MARK: - Level Loading

    func loadLevel(_ levelId: String) -> LevelData? {
        // First try to load from JSON file
        if let level = loadLevelFromFile(levelId) {
            return level
        }

        // Fall back to procedurally generated level
        return generateLevel(levelId)
    }

    private func loadLevelFromFile(_ levelId: String) -> LevelData? {
        // In production, this would load from a JSON file
        // For now, return nil to use procedural generation
        return nil
    }

    // MARK: - Procedural Level Generation

    private func generateLevel(_ levelId: String) -> LevelData {
        // Parse level ID
        let components = levelId.split(separator: "-")
        guard components.count == 2,
              let worldNum = Int(components[0].dropFirst()),
              let levelNum = Int(components[1].dropFirst())
        else {
            return generateDefaultLevel()
        }

        let tileSize = LevelConstants.tileSize
        let levelWidth: CGFloat = 5000 + CGFloat(levelNum) * 1000  // Longer levels as you progress
        let levelHeight: CGFloat = 1500

        // Starting position
        let startPosition = CGPointData(x: 200, y: 300)

        // Finish position
        let finishPosition = CGPointData(x: levelWidth - 300, y: 300)

        // Generate platforms
        var platforms: [PlatformData] = []

        // Ground platform
        platforms.append(PlatformData(
            position: CGPointData(x: levelWidth / 2, y: 100),
            size: CGSizeData(width: levelWidth, height: tileSize),
            type: .solid,
            waypoints: nil,
            moveSpeed: nil
        ))

        // Generate floating platforms
        let platformCount = 20 + levelNum * 5
        for i in 0..<platformCount {
            let x = CGFloat(i + 1) * (levelWidth / CGFloat(platformCount + 1))
            let y = CGFloat.random(in: 250...800)
            let width = CGFloat.random(in: 128...256)

            let platformType: PlatformData.PlatformType
            let random = Float.random(in: 0...1)

            if levelNum >= 2 && random > 0.8 {
                platformType = .moving
            } else if levelNum >= 3 && random > 0.9 {
                platformType = .oneWay
            } else {
                platformType = .solid
            }

            var waypoints: [CGPointData]? = nil
            var moveSpeed: CGFloat? = nil

            if platformType == .moving {
                waypoints = [
                    CGPointData(x: x - 100, y: y),
                    CGPointData(x: x + 100, y: y)
                ]
                moveSpeed = PhysicsConstants.movingPlatformSpeed
            }

            platforms.append(PlatformData(
                position: CGPointData(x: x, y: y),
                size: CGSizeData(width: width, height: tileSize),
                type: platformType,
                waypoints: waypoints,
                moveSpeed: moveSpeed
            ))
        }

        // Generate enemies
        var enemies: [EnemyData] = []
        let enemyCount = 5 + levelNum * 2

        for i in 0..<enemyCount {
            let x = CGFloat(i + 1) * (levelWidth / CGFloat(enemyCount + 1)) + CGFloat.random(in: -100...100)
            let y: CGFloat = 300

            let enemyType: EnemyData.EnemyType
            let random = Float.random(in: 0...1)

            if levelNum >= 3 && random > 0.7 {
                enemyType = .flyer
            } else if levelNum >= 2 && random > 0.85 {
                enemyType = .spinner
            } else {
                enemyType = .walker
            }

            enemies.append(EnemyData(
                position: CGPointData(x: x, y: y),
                type: enemyType,
                patrolDistance: 200,
                moveSpeed: PhysicsConstants.enemySpeed
            ))
        }

        // Generate collectibles
        var collectibles: [CollectibleData] = []

        // Coins
        let coinCount = GameConstants.coinsPerLevel
        for i in 0..<coinCount {
            let x = CGFloat.random(in: 300...(levelWidth - 300))
            let y = CGFloat.random(in: 250...900)

            collectibles.append(CollectibleData(
                position: CGPointData(x: x, y: y),
                type: .coin
            ))
        }

        // Stars (3 per level)
        for i in 0..<GameConstants.starsPerLevel {
            let x = CGFloat(i + 1) * (levelWidth / CGFloat(GameConstants.starsPerLevel + 1))
            let y = CGFloat.random(in: 600...1000)

            collectibles.append(CollectibleData(
                position: CGPointData(x: x, y: y),
                type: .star
            ))
        }

        // Hearts (1-2 per level)
        let heartCount = levelNum > 2 ? 2 : 1
        for i in 0..<heartCount {
            let x = CGFloat.random(in: 1000...(levelWidth - 1000))
            let y = CGFloat.random(in: 400...700)

            collectibles.append(CollectibleData(
                position: CGPointData(x: x, y: y),
                type: .heart
            ))
        }

        // Power-ups (1-3 per level in later worlds)
        if levelNum >= 2 {
            let powerUpCount = min(levelNum - 1, 3)
            for i in 0..<powerUpCount {
                let x = CGFloat(i + 1) * (levelWidth / CGFloat(powerUpCount + 1))
                let y = CGFloat.random(in: 500...800)

                let powerUpTypes: [CollectibleData.CollectibleType] = [
                    .powerUpSpeed, .powerUpJump, .powerUpInvincibility
                ]
                let type = powerUpTypes[i % powerUpTypes.count]

                collectibles.append(CollectibleData(
                    position: CGPointData(x: x, y: y),
                    type: type
                ))
            }
        }

        // Checkpoints
        var checkpoints: [CGPointData] = []
        let checkpointCount = Int(levelWidth / LevelConstants.checkpointDistance)
        for i in 1...checkpointCount {
            let x = CGFloat(i) * LevelConstants.checkpointDistance
            checkpoints.append(CGPointData(x: x, y: 300))
        }

        // Background color based on world
        let backgroundColor: String
        switch worldNum {
        case 1:
            backgroundColor = "skyBlue"
        case 2:
            backgroundColor = "pink"
        case 3:
            backgroundColor = "oceanBlue"
        default:
            backgroundColor = "skyBlue"
        }

        return LevelData(
            id: levelId,
            worldId: worldNum,
            levelNumber: levelNum,
            name: "Level \(levelNum)",
            platforms: platforms,
            enemies: enemies,
            collectibles: collectibles,
            startPosition: startPosition,
            finishPosition: finishPosition,
            checkpoints: checkpoints,
            levelWidth: levelWidth,
            levelHeight: levelHeight,
            backgroundColor: backgroundColor
        )
    }

    private func generateDefaultLevel() -> LevelData {
        return generateLevel("W1-L1")
    }

    // MARK: - Level Helpers

    func getAllLevels() -> [String] {
        var levels: [String] = []
        for world in WorldInfo.allWorlds {
            for level in 1...world.levelCount {
                levels.append("W\(world.id)-L\(level)")
            }
        }
        return levels
    }

    func getLevelsForWorld(_ worldId: Int) -> [String] {
        guard let world = WorldInfo.world(withId: worldId) else { return [] }

        var levels: [String] = []
        for level in 1...world.levelCount {
            levels.append("W\(worldId)-L\(level)")
        }
        return levels
    }

    func getNextLevel(after levelId: String) -> String? {
        let components = levelId.split(separator: "-")
        guard components.count == 2,
              let worldNum = Int(components[0].dropFirst()),
              let levelNum = Int(components[1].dropFirst())
        else { return nil }

        if let world = WorldInfo.world(withId: worldNum) {
            if levelNum < world.levelCount {
                return "W\(worldNum)-L\(levelNum + 1)"
            } else if let nextWorld = WorldInfo.world(withId: worldNum + 1) {
                return "W\(nextWorld.id)-L1"
            }
        }

        return nil
    }
}
