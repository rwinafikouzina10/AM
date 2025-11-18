//
//  SaveManager.swift
//  Ayden and Amin's Adventure
//
//  Manages game save data persistence
//

import Foundation

class SaveManager {
    static let shared = SaveManager()

    private var saveData: SaveData

    private init() {
        // Load existing save data or create new
        if let data = UserDefaults.standard.data(forKey: SaveKeys.saveData),
           let decoded = try? JSONDecoder().decode(SaveData.self, from: data) {
            self.saveData = decoded
        } else {
            self.saveData = SaveData()
            save()
        }
    }

    // MARK: - Save/Load

    func save() {
        saveData.lastPlayedDate = Date()
        if let encoded = try? JSONEncoder().encode(saveData) {
            UserDefaults.standard.set(encoded, forKey: SaveKeys.saveData)
            UserDefaults.standard.synchronize()
        }
    }

    func resetAllProgress() {
        saveData = SaveData()
        save()
    }

    // MARK: - Level Progress

    func completeLevel(_ levelId: String, stars: Int, coins: Int, time: TimeInterval) {
        saveData.completeLevel(levelId, stars: stars, coins: coins, time: time)
        save()
    }

    func unlockLevel(_ levelId: String) {
        saveData.unlockLevel(levelId)
        save()
    }

    func isLevelUnlocked(_ levelId: String) -> Bool {
        return saveData.isLevelUnlocked(levelId)
    }

    func getStars(for levelId: String) -> Int {
        return saveData.getStars(for: levelId)
    }

    func getCoins(for levelId: String) -> Int {
        return saveData.getCoins(for: levelId)
    }

    func getBestTime(for levelId: String) -> TimeInterval? {
        return saveData.getBestTime(for: levelId)
    }

    // MARK: - Settings

    var settings: GameSettings {
        get { return saveData.settings }
        set {
            saveData.settings = newValue
            save()
        }
    }

    var musicVolume: Float {
        get { return saveData.settings.musicVolume }
        set {
            saveData.settings.musicVolume = newValue
            save()
        }
    }

    var sfxVolume: Float {
        get { return saveData.settings.sfxVolume }
        set {
            saveData.settings.sfxVolume = newValue
            save()
        }
    }

    var selectedCharacter: String {
        get { return saveData.settings.selectedCharacter }
        set {
            saveData.settings.selectedCharacter = newValue
            save()
        }
    }

    // MARK: - Statistics

    var totalCoins: Int {
        return saveData.totalCoins
    }

    var totalStars: Int {
        return saveData.totalStars
    }

    var currentLevelId: String {
        get { return saveData.currentLevelId }
        set {
            saveData.currentLevelId = newValue
            save()
        }
    }

    var unlockedCharacters: [String] {
        return saveData.unlockedCharacters
    }

    func isCharacterUnlocked(_ character: String) -> Bool {
        return saveData.unlockedCharacters.contains(character)
    }

    // MARK: - Play Time

    func addPlayTime(_ time: TimeInterval) {
        saveData.totalPlayTime += time
        save()
    }

    var totalPlayTime: TimeInterval {
        return saveData.totalPlayTime
    }
}
