//
//  Player.swift
//  Ayden and Amin's Adventure
//
//  Player character entity
//

import Foundation
import SpriteKit

class Player: GameObject {
    // Components
    private var movementComponent: MovementComponent!
    private var jumpComponent: JumpComponent!
    private var healthComponent: HealthComponent!

    // State
    enum State {
        case idle
        case running
        case jumping
        case falling
        case hurt
        case dead
    }

    private(set) var state: State = .idle
    private var facingRight: Bool = true

    // Power-ups
    private var activePowerUp: PowerUpType?
    private var powerUpTimer: TimeInterval = 0

    // Character type
    let characterType: CharacterType

    // Stats
    var coinsCollected: Int = 0
    var starsCollected: Int = 0

    // MARK: - Initialization

    init(characterType: CharacterType) {
        self.characterType = characterType

        let size = characterType.size
        let color: SKColor = characterType == .ayden ? Colors.primaryBlue : Colors.primaryGreen

        super.init(texture: nil, color: color, size: size)

        self.name = "player"
        setupPhysics()
        setupComponents()
    }

    required init?(coder aDecoder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    // MARK: - Setup

    private func setupPhysics() {
        physicsBody = SKPhysicsBody(rectangleOf: size)
        physicsBody?.categoryBitMask = PhysicsCategory.player
        physicsBody?.collisionBitMask = PhysicsCategory.playerCollisionMask
        physicsBody?.contactTestBitMask = PhysicsCategory.playerContactMask
        physicsBody?.allowsRotation = false
        physicsBody?.mass = PhysicsConstants.playerMass
        physicsBody?.friction = PhysicsConstants.playerFriction
        physicsBody?.restitution = PhysicsConstants.playerRestitution
    }

    private func setupComponents() {
        // Movement component
        movementComponent = MovementComponent()
        addComponent(movementComponent)

        // Jump component
        jumpComponent = JumpComponent()
        addComponent(jumpComponent)

        // Health component
        healthComponent = HealthComponent(maxHealth: GameConstants.playerStartingLives)
        addComponent(healthComponent)

        healthComponent.onDeath = { [weak self] in
            self?.handleDeath()
        }

        healthComponent.onDamage = { [weak self] in
            self?.handleDamage()
        }
    }

    // MARK: - Update

    override func update(deltaTime: TimeInterval) {
        super.update(deltaTime: deltaTime)

        // Update power-up timer
        if powerUpTimer > 0 {
            powerUpTimer -= deltaTime
            if powerUpTimer <= 0 {
                deactivatePowerUp()
            }
        }

        // Update state
        updateState()

        // Limit velocity
        if let physicsBody = physicsBody {
            physicsBody.velocity.dx = physicsBody.velocity.dx.clamped(
                min: -PhysicsConstants.maxVelocityX,
                max: PhysicsConstants.maxVelocityX
            )
            physicsBody.velocity.dy = physicsBody.velocity.dy.clamped(
                min: -PhysicsConstants.maxVelocityY,
                max: PhysicsConstants.maxVelocityY
            )
        }

        // Update facing direction
        if let dx = physicsBody?.velocity.dx, abs(dx) > 10 {
            facingRight = dx > 0
            xScale = facingRight ? 1 : -1
        }
    }

    private func updateState() {
        guard !healthComponent.isDead else {
            state = .dead
            return
        }

        if let velocity = physicsBody?.velocity {
            if jumpComponent.isGrounded {
                if abs(velocity.dx) > 10 {
                    state = .running
                } else {
                    state = .idle
                }
            } else {
                if velocity.dy > 0 {
                    state = .jumping
                } else {
                    state = .falling
                }
            }
        }
    }

    // MARK: - Input Handling

    func moveLeft(_ strength: CGFloat = 1.0) {
        movementComponent.move(direction: -strength)
    }

    func moveRight(_ strength: CGFloat = 1.0) {
        movementComponent.move(direction: strength)
    }

    func stopMoving() {
        movementComponent.stop()
    }

    func jump() {
        jumpComponent.jump()
    }

    func releaseJump() {
        jumpComponent.releaseJump()
    }

    // MARK: - Collision Handling

    func setGrounded(_ grounded: Bool) {
        jumpComponent.setGrounded(grounded)
    }

    func handleEnemyCollision(_ enemy: Enemy, contactPoint: CGPoint) {
        // Check if player is above enemy (jump on top to defeat)
        if position.y > enemy.position.y + enemy.size.height / 4 {
            // Defeated enemy
            enemy.defeat()

            // Bounce up
            physicsBody?.velocity.dy = 0
            physicsBody?.applyImpulse(CGVector(dx: 0, dy: 300))

            AudioManager.shared.playEnemyDefeatSound()
        } else {
            // Take damage
            takeDamage()
        }
    }

    func collectCoin() {
        coinsCollected += 1
        AudioManager.shared.playCoinSound()
        NotificationCenter.default.post(name: .coinCollected, object: coinsCollected)
    }

    func collectStar() {
        starsCollected += 1
        AudioManager.shared.playStarSound()
        NotificationCenter.default.post(name: .starCollected, object: starsCollected)
    }

    func collectHeart() {
        healthComponent.heal(1)
    }

    // MARK: - Power-Ups

    func activatePowerUp(_ type: PowerUpType) {
        // Deactivate current power-up if any
        deactivatePowerUp()

        activePowerUp = type
        powerUpTimer = type.duration

        // Apply power-up effects
        switch type {
        case .speed:
            movementComponent.moveSpeed *= 1.5
            movementComponent.maxSpeed *= 1.5
        case .jump:
            jumpComponent.jumpImpulse *= 1.3
            jumpComponent.doubleJumpImpulse *= 1.3
        case .invincibility:
            healthComponent.makeInvincible(duration: type.duration)
        }

        AudioManager.shared.playPowerUpSound()
        NotificationCenter.default.post(name: .powerUpActivated, object: type)
    }

    private func deactivatePowerUp() {
        guard let powerUp = activePowerUp else { return }

        // Reverse power-up effects
        switch powerUp {
        case .speed:
            movementComponent.moveSpeed = PhysicsConstants.moveSpeed
            movementComponent.maxSpeed = PhysicsConstants.maxVelocityX
        case .jump:
            jumpComponent.jumpImpulse = PhysicsConstants.jumpImpulse
            jumpComponent.doubleJumpImpulse = PhysicsConstants.doubleJumpImpulse
        case .invincibility:
            // Handled by health component
            break
        }

        activePowerUp = nil
        powerUpTimer = 0
    }

    // MARK: - Damage & Death

    func takeDamage(_ amount: Int = 1) {
        healthComponent.takeDamage(amount)
    }

    private func handleDamage() {
        // Push back slightly
        let pushDirection: CGFloat = facingRight ? -1 : 1
        physicsBody?.applyImpulse(CGVector(dx: pushDirection * 200, dy: 100))
    }

    private func handleDeath() {
        state = .dead
        physicsBody?.velocity = .zero

        // Death animation
        let fadeOut = SKAction.fadeAlpha(to: 0, duration: 0.5)
        let scaleDown = SKAction.scale(to: 0.5, duration: 0.5)
        let group = SKAction.group([fadeOut, scaleDown])

        run(group) { [weak self] in
            self?.respawn()
        }
    }

    private func respawn() {
        // Reset state
        alpha = 1.0
        setScale(1.0)
        state = .idle
        healthComponent.reset()
        physicsBody?.velocity = .zero
        activePowerUp = nil
        powerUpTimer = 0

        // Notify game scene to respawn
        NotificationCenter.default.post(name: .playerDied, object: nil)
    }

    // MARK: - Animation Callbacks

    func onJump() {
        // Trigger jump animation or particle effect
    }

    func onLand() {
        // Trigger land animation or particle effect
    }

    // MARK: - Properties

    var health: Int {
        return healthComponent.currentHealth
    }

    var maxHealth: Int {
        return healthComponent.maxHealth
    }

    var isInvincible: Bool {
        return healthComponent.isInvincible
    }

    var currentPowerUp: PowerUpType? {
        return activePowerUp
    }

    var powerUpTimeRemaining: TimeInterval {
        return powerUpTimer
    }
}
