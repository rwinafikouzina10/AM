//
//  HealthComponent.swift
//  Ayden and Amin's Adventure
//
//  Manages health and lives
//

import Foundation
import SpriteKit

class HealthComponent: Component {
    weak var gameObject: GameObject?

    var maxHealth: Int
    private(set) var currentHealth: Int
    private(set) var isInvincible: Bool = false
    private var invincibilityTimer: TimeInterval = 0

    var onDeath: (() -> Void)?
    var onDamage: (() -> Void)?
    var onHeal: (() -> Void)?

    init(maxHealth: Int = 3) {
        self.maxHealth = maxHealth
        self.currentHealth = maxHealth
    }

    func update(deltaTime: TimeInterval) {
        if invincibilityTimer > 0 {
            invincibilityTimer -= deltaTime
            if invincibilityTimer <= 0 {
                isInvincible = false
                stopInvincibilityVisuals()
            }
        }
    }

    // MARK: - Health Management

    func takeDamage(_ amount: Int = 1) {
        guard !isInvincible else { return }

        currentHealth -= amount
        currentHealth = max(0, currentHealth)

        if currentHealth > 0 {
            // Survived damage
            makeInvincible(duration: 2.0)  // Brief invincibility after hit
            AudioManager.shared.playHurtSound()
            onDamage?()

            // Flash effect
            if let sprite = gameObject as? SKSpriteNode {
                sprite.flash()
            }
        } else {
            // Died
            die()
        }

        // Post notification
        NotificationCenter.default.post(name: Notification.Name("healthChanged"), object: currentHealth)
    }

    func heal(_ amount: Int = 1) {
        currentHealth += amount
        currentHealth = min(maxHealth, currentHealth)
        onHeal?()

        // Post notification
        NotificationCenter.default.post(name: Notification.Name("healthChanged"), object: currentHealth)
    }

    func makeInvincible(duration: TimeInterval) {
        isInvincible = true
        invincibilityTimer = duration
        startInvincibilityVisuals()
    }

    private func die() {
        AudioManager.shared.playHurtSound()
        onDeath?()
        NotificationCenter.default.post(name: .playerDied, object: nil)
    }

    // MARK: - Visual Effects

    private func startInvincibilityVisuals() {
        guard let sprite = gameObject as? SKSpriteNode else { return }

        // Flashing effect
        let fadeOut = SKAction.fadeAlpha(to: 0.3, duration: 0.1)
        let fadeIn = SKAction.fadeAlpha(to: 1.0, duration: 0.1)
        let sequence = SKAction.sequence([fadeOut, fadeIn])
        sprite.run(SKAction.repeatForever(sequence), withKey: "invincibility")
    }

    private func stopInvincibilityVisuals() {
        gameObject?.removeAction(forKey: "invincibility")
        (gameObject as? SKSpriteNode)?.alpha = 1.0
    }

    // MARK: - State

    var isDead: Bool {
        return currentHealth <= 0
    }

    func reset() {
        currentHealth = maxHealth
        isInvincible = false
        invincibilityTimer = 0
    }
}
