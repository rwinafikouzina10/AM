//
//  MovementComponent.swift
//  Ayden and Amin's Adventure
//
//  Handles horizontal movement for entities
//

import Foundation
import SpriteKit

class MovementComponent: Component {
    weak var gameObject: GameObject?

    var moveSpeed: CGFloat = PhysicsConstants.moveSpeed
    var maxSpeed: CGFloat = PhysicsConstants.maxVelocityX
    var acceleration: CGFloat = 1500.0
    var friction: CGFloat = 0.9

    var moveDirection: CGFloat = 0  // -1 for left, 0 for stop, 1 for right
    var velocityX: CGFloat = 0

    func update(deltaTime: TimeInterval) {
        guard let gameObject = gameObject,
              let physicsBody = gameObject.physicsBody else { return }

        // Apply movement
        if moveDirection != 0 {
            velocityX += moveDirection * acceleration * CGFloat(deltaTime)
            velocityX = velocityX.clamped(min: -maxSpeed, max: maxSpeed)
        } else {
            // Apply friction when not moving
            velocityX *= friction
            if abs(velocityX) < 1.0 {
                velocityX = 0
            }
        }

        // Update physics body velocity
        physicsBody.velocity.dx = velocityX
    }

    func move(direction: CGFloat) {
        moveDirection = direction.clamped(min: -1, max: 1)
    }

    func stop() {
        moveDirection = 0
    }
}
