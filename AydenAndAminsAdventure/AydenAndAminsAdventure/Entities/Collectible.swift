//
//  Collectible.swift
//  Ayden and Amin's Adventure
//
//  Collectible items (coins, stars, power-ups)
//

import Foundation
import SpriteKit

class Collectible: SKSpriteNode {
    let collectibleType: CollectibleData.CollectibleType
    private(set) var isCollected: Bool = false

    // MARK: - Initialization

    init(data: CollectibleData) {
        self.collectibleType = data.type

        let size: CGSize
        let color: SKColor

        switch data.type {
        case .coin:
            size = CGSize(width: 24, height: 24)
            color = Colors.coinGold
        case .star:
            size = CGSize(width: 32, height: 32)
            color = Colors.starYellow
        case .heart:
            size = CGSize(width: 28, height: 28)
            color = SKColor.red
        case .powerUpSpeed:
            size = CGSize(width: 32, height: 32)
            color = SKColor.cyan
        case .powerUpJump:
            size = CGSize(width: 32, height: 32)
            color = SKColor.orange
        case .powerUpInvincibility:
            size = CGSize(width: 32, height: 32)
            color = SKColor.yellow
        }

        super.init(texture: nil, color: color, size: size)

        self.position = data.position.cgPoint
        self.name = "collectible"

        setupPhysics()
        setupAnimation()
    }

    required init?(coder aDecoder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    // MARK: - Setup

    private func setupPhysics() {
        physicsBody = SKPhysicsBody(circleOfRadius: size.width / 2)
        physicsBody?.isDynamic = false
        physicsBody?.affectedByGravity = false
        physicsBody?.categoryBitMask = PhysicsCategory.collectible
        physicsBody?.collisionBitMask = PhysicsCategory.collectibleCollisionMask
        physicsBody?.contactTestBitMask = PhysicsCategory.collectibleContactMask
    }

    private func setupAnimation() {
        switch collectibleType {
        case .coin:
            // Rotate animation
            let rotate = SKAction.rotate(byAngle: .pi * 2, duration: AnimationConstants.coinRotationDuration)
            run(SKAction.repeatForever(rotate))

        case .star:
            // Pulse animation
            pulse(duration: AnimationConstants.starPulseDuration)

        case .heart:
            // Gentle pulse
            pulse(scale: 1.1, duration: 1.0)

        case .powerUpSpeed, .powerUpJump, .powerUpInvincibility:
            // Hover animation
            let moveUp = SKAction.moveBy(x: 0, y: 10, duration: 0.8)
            moveUp.timingMode = .easeInEaseOut
            let moveDown = moveUp.reversed()
            let sequence = SKAction.sequence([moveUp, moveDown])
            run(SKAction.repeatForever(sequence))

            // Also pulse
            pulse(scale: 1.15, duration: 0.8)
        }
    }

    // MARK: - Collection

    func collect() {
        guard !isCollected else { return }

        isCollected = true
        physicsBody?.categoryBitMask = PhysicsCategory.none

        // Collection animation
        let scaleUp = SKAction.scale(to: 1.3, duration: 0.1)
        let fadeOut = SKAction.fadeAlpha(to: 0, duration: 0.2)
        let moveUp = SKAction.moveBy(x: 0, y: 30, duration: 0.3)
        let group = SKAction.group([fadeOut, moveUp])
        let sequence = SKAction.sequence([scaleUp, group])

        run(sequence) { [weak self] in
            self?.removeFromParent()
        }

        // Particle effect
        createCollectionParticles()
    }

    private func createCollectionParticles() {
        guard let parent = parent else { return }

        let particleCount = 8
        for i in 0..<particleCount {
            let particle = SKSpriteNode(color: color, size: CGSize(width: 4, height: 4))
            particle.position = position
            particle.zPosition = ZPosition.particles
            parent.addChild(particle)

            let angle = (CGFloat(i) / CGFloat(particleCount)) * .pi * 2
            let distance: CGFloat = 40
            let dx = cos(angle) * distance
            let dy = sin(angle) * distance

            let move = SKAction.moveBy(x: dx, y: dy, duration: 0.3)
            let fade = SKAction.fadeAlpha(to: 0, duration: 0.3)
            let group = SKAction.group([move, fade])

            particle.run(group) {
                particle.removeFromParent()
            }
        }
    }

    // MARK: - Power-Up Type

    var powerUpType: PowerUpType? {
        switch collectibleType {
        case .powerUpSpeed:
            return .speed
        case .powerUpJump:
            return .jump
        case .powerUpInvincibility:
            return .invincibility
        default:
            return nil
        }
    }
}
