//
//  PhysicsCategories.swift
//  Ayden and Amin's Adventure
//
//  Physics category bit masks for collision detection
//

import Foundation

struct PhysicsCategory {
    static let none: UInt32 = 0
    static let player: UInt32 = 0b1              // 1
    static let ground: UInt32 = 0b10             // 2
    static let platform: UInt32 = 0b100          // 4
    static let enemy: UInt32 = 0b1000            // 8
    static let collectible: UInt32 = 0b10000     // 16
    static let hazard: UInt32 = 0b100000         // 32
    static let enemyBarrier: UInt32 = 0b1000000  // 64
    static let powerUp: UInt32 = 0b10000000      // 128
    static let checkpoint: UInt32 = 0b100000000  // 256
    static let finish: UInt32 = 0b1000000000     // 512
}

// MARK: - Collision Configurations

extension PhysicsCategory {
    // Player collides with: ground, platforms, enemies, hazards, collectibles, powerups, checkpoint, finish
    static let playerCollisionMask: UInt32 = ground | platform | enemy | hazard | collectible | powerUp | checkpoint | finish

    // Player contacts with: enemies, collectibles, powerups, checkpoint, finish
    static let playerContactMask: UInt32 = enemy | collectible | powerUp | checkpoint | finish | hazard

    // Enemy collides with: ground, platforms, barriers
    static let enemyCollisionMask: UInt32 = ground | platform | enemyBarrier | player

    // Enemy contacts with: player, barriers
    static let enemyContactMask: UInt32 = player | enemyBarrier

    // Collectibles don't collide with anything (pass through)
    static let collectibleCollisionMask: UInt32 = none

    // Collectibles contact with player only
    static let collectibleContactMask: UInt32 = player
}
