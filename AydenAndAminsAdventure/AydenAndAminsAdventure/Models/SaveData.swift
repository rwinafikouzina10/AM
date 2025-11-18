//
//  SaveData.swift
//  Ayden and Amin's Adventure
//
//  Data model for save game data
//

import Foundation

// MARK: - Save Data

struct SaveData: Codable {
    var currentLevelId: String
    var levelProgress: [String: LevelProgress]  // levelId: progress
    var totalCoins: Int
    var totalStars: Int
    var settings: GameSettings
    var unlockedCharacters: [String]
    var totalPlayTime: TimeInterval
    var lastPlayedDate: Date

    init() {
        self.currentLevelId = "W1-L1"
        self.levelProgress = [:]
        self.totalCoins = 0
        self.totalStars = 0
        self.settings = GameSettings()
        self.unlockedCharacters = ["ayden"]  // Ayden is unlocked by default
        self.totalPlayTime = 0
        self.lastPlayedDate = Date()

        // Initialize first level as unlocked
        var firstLevel = LevelProgress(levelId: "W1-L1")
        firstLevel.isUnlocked = true
        self.levelProgress["W1-L1"] = firstLevel
    }

    // MARK: - Level Progress Methods

    mutating func unlockLevel(_ levelId: String) {
        if levelProgress[levelId] == nil {
            var progress = LevelProgress(levelId: levelId)
            progress.isUnlocked = true
            levelProgress[levelId] = progress
        } else {
            levelProgress[levelId]?.isUnlocked = true
        }
    }

    mutating func completeLevel(_ levelId: String, stars: Int, coins: Int, time: TimeInterval) {
        var progress = levelProgress[levelId] ?? LevelProgress(levelId: levelId)
        progress.completed = true
        progress.isUnlocked = true

        // Update stars (keep the best)
        if stars > progress.starsCollected {
            let starDifference = stars - progress.starsCollected
            progress.starsCollected = stars
            totalStars += starDifference
        }

        // Update coins (keep the best)
        if coins > progress.coinsCollected {
            let coinDifference = coins - progress.coinsCollected
            progress.coinsCollected = coins
            totalCoins += coinDifference
        }

        // Update best time
        if let bestTime = progress.bestTime {
            if time < bestTime {
                progress.bestTime = time
            }
        } else {
            progress.bestTime = time
        }

        levelProgress[levelId] = progress

        // Unlock next level
        unlockNextLevel(after: levelId)
    }

    mutating func unlockNextLevel(after levelId: String) {
        // Parse level ID (format: W1-L1)
        let components = levelId.split(separator: "-")
        guard components.count == 2,
              let worldNum = Int(components[0].dropFirst()),  // Remove 'W'
              let levelNum = Int(components[1].dropFirst())   // Remove 'L'
        else { return }

        let nextLevelId: String
        if let world = WorldInfo.world(withId: worldNum) {
            if levelNum < world.levelCount {
                // Next level in same world
                nextLevelId = "W\(worldNum)-L\(levelNum + 1)"
            } else {
                // First level of next world
                nextLevelId = "W\(worldNum + 1)-L1"
            }

            unlockLevel(nextLevelId)

            // Unlock Amin after completing World 1
            if worldNum == 1 && levelNum == 5 {
                if !unlockedCharacters.contains("amin") {
                    unlockedCharacters.append("amin")
                }
            }
        }
    }

    func isLevelUnlocked(_ levelId: String) -> Bool {
        return levelProgress[levelId]?.isUnlocked ?? false
    }

    func getStars(for levelId: String) -> Int {
        return levelProgress[levelId]?.starsCollected ?? 0
    }

    func getCoins(for levelId: String) -> Int {
        return levelProgress[levelId]?.coinsCollected ?? 0
    }

    func getBestTime(for levelId: String) -> TimeInterval? {
        return levelProgress[levelId]?.bestTime
    }
}
