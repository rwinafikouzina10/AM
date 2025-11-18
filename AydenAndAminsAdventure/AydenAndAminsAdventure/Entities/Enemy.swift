//
//  Enemy.swift
//  Ayden and Amin's Adventure
//
//  Enemy entity with AI behavior
//

import Foundation
import SpriteKit

class Enemy: GameObject {
    let enemyType: EnemyData.EnemyType
    private var moveSpeed: CGFloat
    private var patrolDistance: CGFloat
    private var startPosition: CGPoint = .zero
    private var moveDirection: CGFloat = 1  // 1 for right, -1 for left
    private var isDefeated: Bool = false

    // MARK: - Initialization

    init(type: EnemyData.EnemyType, speed: CGFloat, patrolDistance: CGFloat) {
        self.enemyType = type
        self.moveSpeed = speed
        self.patrolDistance = patrolDistance

        let size: CGSize
        let color: SKColor

        switch type {
        case .walker:
            size = CGSize(width: 48, height: 48)
            color = Colors.warningRed
        case .flyer:
            size = CGSize(width: 40, height: 40)
            color = SKColor.purple
        case .spinner:
            size = CGSize(width: 32, height: 32)
            color = SKColor.orange
        }

        super.init(texture: nil, color: color, size: size)

        self.name = "enemy"
        setupPhysics()
    }

    required init?(coder aDecoder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    // MARK: - Setup

    private func setupPhysics() {
        switch enemyType {
        case .walker:
            physicsBody = SKPhysicsBody(rectangleOf: size)
            physicsBody?.affectedByGravity = true
            physicsBody?.allowsRotation = false

        case .flyer:
            physicsBody = SKPhysicsBody(rectangleOf: size)
            physicsBody?.affectedByGravity = false
            physicsBody?.allowsRotation = false

        case .spinner:
            physicsBody = SKPhysicsBody(circleOfRadius: size.width / 2)
            physicsBody?.affectedByGravity = false
            physicsBody?.allowsRotation = true

            // Start spinning
            let rotate = SKAction.rotate(byAngle: .pi * 2, duration: 2.0)
            run(SKAction.repeatForever(rotate))
        }

        physicsBody?.categoryBitMask = PhysicsCategory.enemy
        physicsBody?.collisionBitMask = PhysicsCategory.enemyCollisionMask
        physicsBody?.contactTestBitMask = PhysicsCategory.enemyContactMask
        physicsBody?.mass = 0.5
        physicsBody?.friction = 0.2
        physicsBody?.restitution = 0
    }

    override func setup() {
        super.setup()
        startPosition = position
    }

    // MARK: - Update

    override func update(deltaTime: TimeInterval) {
        super.update(deltaTime: deltaTime)

        guard !isDefeated else { return }

        switch enemyType {
        case .walker:
            updateWalkerBehavior()
        case .flyer:
            updateFlyerBehavior()
        case .spinner:
            // Spinners don't move
            break
        }

        // Face movement direction
        if moveDirection != 0 {
            xScale = moveDirection > 0 ? 1 : -1
        }
    }

    // MARK: - AI Behaviors

    private func updateWalkerBehavior() {
        // Patrol back and forth
        let distanceFromStart = position.x - startPosition.x

        if abs(distanceFromStart) > patrolDistance {
            turnAround()
        }

        // Move in current direction
        physicsBody?.velocity.dx = moveDirection * moveSpeed
    }

    private func updateFlyerBehavior() {
        // Fly in a sine wave pattern
        let time = Date().timeIntervalSinceReferenceDate
        let yOffset = sin(time * 2) * 50

        let targetY = startPosition.y + yOffset
        let targetX = startPosition.x + (cos(time * 0.5) * patrolDistance)

        // Move towards target
        let dx = (targetX - position.x) * 0.1
        let dy = (targetY - position.y) * 0.1

        physicsBody?.velocity = CGVector(dx: dx, dy: dy)
    }

    func turnAround() {
        moveDirection *= -1
    }

    // MARK: - Defeat

    func defeat() {
        guard !isDefeated else { return }

        isDefeated = true
        physicsBody?.categoryBitMask = PhysicsCategory.none
        physicsBody?.collisionBitMask = PhysicsCategory.none
        physicsBody?.contactTestBitMask = PhysicsCategory.none

        // Defeat animation
        let fadeOut = SKAction.fadeAlpha(to: 0, duration: 0.3)
        let scaleDown = SKAction.scale(to: 0.5, duration: 0.3)
        let rotate = SKAction.rotate(byAngle: .pi * 2, duration: 0.3)
        let group = SKAction.group([fadeOut, scaleDown, rotate])

        run(group) { [weak self] in
            self?.removeFromParent()
        }
    }

    // MARK: - Collision Response

    func hitBarrier() {
        if enemyType == .walker {
            turnAround()
        }
    }
}
