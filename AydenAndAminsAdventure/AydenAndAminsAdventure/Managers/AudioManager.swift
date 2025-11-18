//
//  AudioManager.swift
//  Ayden and Amin's Adventure
//
//  Manages all audio playback (music and sound effects)
//

import Foundation
import SpriteKit
import AVFoundation

class AudioManager {
    static let shared = AudioManager()

    private var backgroundMusicPlayer: AVAudioPlayer?
    private var currentMusicTrack: String?
    private var soundEffectPlayers: [String: AVAudioPlayer] = [:]

    private init() {
        setupAudioSession()
    }

    private func setupAudioSession() {
        do {
            try AVAudioSession.sharedInstance().setCategory(.ambient, mode: .default)
            try AVAudioSession.sharedInstance().setActive(true)
        } catch {
            print("Failed to set up audio session: \(error)")
        }
    }

    // MARK: - Background Music

    func playBackgroundMusic(_ filename: String, loop: Bool = true) {
        // Don't restart if already playing
        if currentMusicTrack == filename && backgroundMusicPlayer?.isPlaying == true {
            return
        }

        stopBackgroundMusic()

        // For now, we'll create a silent experience since we don't have actual audio files
        // In production, this would load and play actual music files
        currentMusicTrack = filename

        // Placeholder for actual implementation
        #if DEBUG
        print("🎵 Playing background music: \(filename)")
        #endif
    }

    func stopBackgroundMusic() {
        backgroundMusicPlayer?.stop()
        backgroundMusicPlayer = nil
        currentMusicTrack = nil
    }

    func pauseBackgroundMusic() {
        backgroundMusicPlayer?.pause()
    }

    func resumeBackgroundMusic() {
        backgroundMusicPlayer?.play()
    }

    func setMusicVolume(_ volume: Float) {
        backgroundMusicPlayer?.volume = volume
        SaveManager.shared.musicVolume = volume
    }

    var musicVolume: Float {
        return SaveManager.shared.musicVolume
    }

    // MARK: - Sound Effects

    func playSoundEffect(_ filename: String) {
        // For now, just log the sound effect
        // In production, this would play actual sound files
        #if DEBUG
        print("🔊 Playing sound effect: \(filename)")
        #endif

        // Placeholder for actual implementation
        // In a real app, you would:
        // 1. Load the sound file
        // 2. Create an AVAudioPlayer
        // 3. Set volume based on settings
        // 4. Play the sound
    }

    func setSFXVolume(_ volume: Float) {
        SaveManager.shared.sfxVolume = volume
    }

    var sfxVolume: Float {
        return SaveManager.shared.sfxVolume
    }

    // MARK: - Convenience Methods

    func playJumpSound() {
        playSoundEffect(AudioConstants.jumpSound)
    }

    func playLandSound() {
        playSoundEffect(AudioConstants.landSound)
    }

    func playCoinSound() {
        playSoundEffect(AudioConstants.coinSound)
    }

    func playStarSound() {
        playSoundEffect(AudioConstants.starSound)
    }

    func playPowerUpSound() {
        playSoundEffect(AudioConstants.powerUpSound)
    }

    func playHurtSound() {
        playSoundEffect(AudioConstants.hurtSound)
    }

    func playEnemyDefeatSound() {
        playSoundEffect(AudioConstants.enemyDefeatSound)
    }

    func playVictorySound() {
        playSoundEffect(AudioConstants.victorySound)
    }

    func playGameOverSound() {
        playSoundEffect(AudioConstants.gameOverSound)
    }

    func playButtonSound() {
        playSoundEffect(AudioConstants.buttonSound)
    }

    // MARK: - World Music

    func playMusicForWorld(_ worldId: Int) {
        let musicTrack: String
        switch worldId {
        case 1:
            musicTrack = AudioConstants.world1Music
        case 2:
            musicTrack = AudioConstants.world2Music
        case 3:
            musicTrack = AudioConstants.world3Music
        default:
            musicTrack = AudioConstants.world1Music
        }
        playBackgroundMusic(musicTrack)
    }

    func playMenuMusic() {
        playBackgroundMusic(AudioConstants.menuMusic)
    }
}
