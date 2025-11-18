//
//  JumpComponent.swift
//  Ayden and Amin's Adventure
//
//  Handles jumping mechanics
//

import Foundation
import SpriteKit

class JumpComponent: Component {
    weak var gameObject: GameObject?

    var jumpImpulse: CGFloat = PhysicsConstants.jumpImpulse
    var doubleJumpImpulse: CGFloat = PhysicsConstants.doubleJumpImpulse
    var maxJumps: Int = 2  // Single jump + double jump

    private(set) var jumpsRemaining: Int = 2
    private(set) var isGrounded: Bool = false
    private var jumpPressed: Bool = false
    private var coyoteTimer: TimeInterval = 0
    private var jumpBufferTimer: TimeInterval = 0

    func update(deltaTime: TimeInterval) {
        // Update coyote time
        if coyoteTimer > 0 {
            coyoteTimer -= deltaTime
        }

        // Update jump buffer
        if jumpBufferTimer > 0 {
            jumpBufferTimer -= deltaTime
            if isGrounded || coyoteTimer > 0 {
                performJump()
                jumpBufferTimer = 0
            }
        }
    }

    func jump() {
        jumpBufferTimer = GameConstants.jumpBufferTime

        if canJump() {
            performJump()
            jumpBufferTimer = 0
        }
    }

    func releaseJump() {
        // Reduce upward velocity for variable jump height
        guard let physicsBody = gameObject?.physicsBody else { return }

        if physicsBody.velocity.dy > 0 {
            physicsBody.velocity.dy *= 0.5
        }
    }

    private func canJump() -> Bool {
        return jumpsRemaining > 0 || coyoteTimer > 0
    }

    private func performJump() {
        guard let physicsBody = gameObject?.physicsBody else { return }

        // Cancel downward velocity
        if physicsBody.velocity.dy < 0 {
            physicsBody.velocity.dy = 0
        }

        // Apply jump impulse
        let impulse = jumpsRemaining == maxJumps ? jumpImpulse : doubleJumpImpulse
        physicsBody.applyImpulse(CGVector(dx: 0, dy: impulse))

        jumpsRemaining -= 1
        coyoteTimer = 0  // Cancel coyote time after jump

        // Play jump sound
        AudioManager.shared.playJumpSound()

        // Trigger jump animation
        if let player = gameObject as? Player {
            player.onJump()
        }
    }

    func setGrounded(_ grounded: Bool) {
        let wasGrounded = isGrounded
        isGrounded = grounded

        if grounded && !wasGrounded {
            // Just landed
            jumpsRemaining = maxJumps
            coyoteTimer = 0

            // Play land sound
            AudioManager.shared.playLandSound()

            // Trigger land animation
            if let player = gameObject as? Player {
                player.onLand()
            }
        } else if !grounded && wasGrounded {
            // Just left ground
            coyoteTimer = GameConstants.coyoteTime
        }
    }

    func resetJumps() {
        jumpsRemaining = maxJumps
    }
}
