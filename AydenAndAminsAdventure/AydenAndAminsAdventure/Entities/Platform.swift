//
//  Platform.swift
//  Ayden and Amin's Adventure
//
//  Platform entity with various behaviors
//

import Foundation
import SpriteKit

class Platform: SKSpriteNode {
    let platformType: PlatformData.PlatformType
    private var waypoints: [CGPoint] = []
    private var currentWaypointIndex: Int = 0
    private var moveSpeed: CGFloat = 0
    private var isMoving: Bool = false

    // MARK: - Initialization

    init(data: PlatformData) {
        self.platformType = data.type

        let size = data.size.cgSize
        let color: SKColor

        switch data.type {
        case .solid:
            color = SKColor.brown
        case .moving:
            color = SKColor.blue
        case .breakable:
            color = SKColor.gray
        case .oneWay:
            color = SKColor.green.withAlphaComponent(0.7)
        }

        super.init(texture: nil, color: color, size: size)

        self.position = data.position.cgPoint
        self.name = "platform"

        // Setup waypoints for moving platforms
        if let waypointData = data.waypoints, !waypointData.isEmpty {
            self.waypoints = waypointData.map { $0.cgPoint }
            self.moveSpeed = data.moveSpeed ?? PhysicsConstants.movingPlatformSpeed
            self.isMoving = true
        }

        setupPhysics()
    }

    required init?(coder aDecoder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    // MARK: - Setup

    private func setupPhysics() {
        physicsBody = SKPhysicsBody(rectangleOf: size)
        physicsBody?.isDynamic = platformType == .moving
        physicsBody?.affectedByGravity = false
        physicsBody?.allowsRotation = false
        physicsBody?.categoryBitMask = PhysicsCategory.platform
        physicsBody?.collisionBitMask = PhysicsCategory.none
        physicsBody?.contactTestBitMask = PhysicsCategory.none
        physicsBody?.friction = 0.5
        physicsBody?.restitution = 0

        // One-way platforms use different collision handling
        if platformType == .oneWay {
            physicsBody?.categoryBitMask = PhysicsCategory.platform
        }
    }

    // MARK: - Update

    func update(deltaTime: TimeInterval) {
        guard isMoving && !waypoints.isEmpty else { return }

        let targetWaypoint = waypoints[currentWaypointIndex]
        let distance = position.distance(to: targetWaypoint)

        // Check if reached waypoint
        if distance < 5 {
            currentWaypointIndex = (currentWaypointIndex + 1) % waypoints.count
        } else {
            // Move towards waypoint
            let direction = (targetWaypoint - position).normalized
            let velocity = CGVector(
                dx: direction.x * moveSpeed,
                dy: direction.y * moveSpeed
            )
            physicsBody?.velocity = velocity
        }
    }

    // MARK: - Actions

    func breakPlatform() {
        guard platformType == .breakable else { return }

        // Shake animation
        let shake = SKAction.shake(duration: 0.3, amount: 5)

        run(shake) { [weak self] in
            guard let self = self else { return }

            // Fall and fade out
            self.physicsBody?.affectedByGravity = true
            let fadeOut = SKAction.fadeAlpha(to: 0, duration: 0.5)
            let wait = SKAction.wait(forDuration: 1.0)

            self.run(SKAction.sequence([fadeOut, wait])) {
                self.removeFromParent()
            }
        }
    }
}
