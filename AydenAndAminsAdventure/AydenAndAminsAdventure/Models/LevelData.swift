//
//  LevelData.swift
//  Ayden and Amin's Adventure
//
//  Data models for level configuration
//

import Foundation
import CoreGraphics

// MARK: - Level Data

struct LevelData: Codable {
    let id: String
    let worldId: Int
    let levelNumber: Int
    let name: String
    let platforms: [PlatformData]
    let enemies: [EnemyData]
    let collectibles: [CollectibleData]
    let startPosition: CGPointData
    let finishPosition: CGPointData
    let checkpoints: [CGPointData]
    let levelWidth: CGFloat
    let levelHeight: CGFloat
    let backgroundColor: String

    var fullLevelId: String {
        return "W\(worldId)-L\(levelNumber)"
    }
}

// MARK: - Platform Data

struct PlatformData: Codable {
    let position: CGPointData
    let size: CGSizeData
    let type: PlatformType
    let waypoints: [CGPointData]?  // For moving platforms
    let moveSpeed: CGFloat?

    enum PlatformType: String, Codable {
        case solid
        case moving
        case breakable
        case oneWay
    }
}

// MARK: - Enemy Data

struct EnemyData: Codable {
    let position: CGPointData
    let type: EnemyType
    let patrolDistance: CGFloat?
    let moveSpeed: CGFloat?

    enum EnemyType: String, Codable {
        case walker
        case flyer
        case spinner
    }
}

// MARK: - Collectible Data

struct CollectibleData: Codable {
    let position: CGPointData
    let type: CollectibleType

    enum CollectibleType: String, Codable {
        case coin
        case star
        case heart
        case powerUpSpeed
        case powerUpJump
        case powerUpInvincibility
    }
}

// MARK: - Codable CGPoint

struct CGPointData: Codable {
    let x: CGFloat
    let y: CGFloat

    var cgPoint: CGPoint {
        return CGPoint(x: x, y: y)
    }

    init(x: CGFloat, y: CGFloat) {
        self.x = x
        self.y = y
    }

    init(_ point: CGPoint) {
        self.x = point.x
        self.y = point.y
    }
}

// MARK: - Codable CGSize

struct CGSizeData: Codable {
    let width: CGFloat
    let height: CGFloat

    var cgSize: CGSize {
        return CGSize(width: width, height: height)
    }

    init(width: CGFloat, height: CGFloat) {
        self.width = width
        self.height = height
    }

    init(_ size: CGSize) {
        self.width = size.width
        self.height = size.height
    }
}

// MARK: - Level Progress

struct LevelProgress: Codable {
    let levelId: String
    var isUnlocked: Bool
    var starsCollected: Int
    var coinsCollected: Int
    var bestTime: TimeInterval?
    var completed: Bool

    init(levelId: String) {
        self.levelId = levelId
        self.isUnlocked = false
        self.starsCollected = 0
        self.coinsCollected = 0
        self.bestTime = nil
        self.completed = false
    }
}

// MARK: - World Info

struct WorldInfo {
    let id: Int
    let name: String
    let levelCount: Int
    let backgroundColor: String
    let musicFile: String

    static let allWorlds: [WorldInfo] = [
        WorldInfo(id: 1, name: "Sunny Gardens", levelCount: 5, backgroundColor: "skyBlue", musicFile: AudioConstants.world1Music),
        WorldInfo(id: 2, name: "Candy Kingdom", levelCount: 5, backgroundColor: "pink", musicFile: AudioConstants.world2Music),
        WorldInfo(id: 3, name: "Ocean Paradise", levelCount: 5, backgroundColor: "oceanBlue", musicFile: AudioConstants.world3Music)
    ]

    static func world(withId id: Int) -> WorldInfo? {
        return allWorlds.first(where: { $0.id == id })
    }
}
