//
//  HUD.swift
//  Ayden and Amin's Adventure
//
//  Heads-up display showing game stats
//

import Foundation
import SpriteKit

class HUD: SKNode {
    private var livesLabel: SKLabelNode!
    private var coinsLabel: SKLabelNode!
    private var starsLabel: SKLabelNode!
    private var pauseButton: SKShapeNode!

    private var heartIcons: [SKSpriteNode] = []

    var onPause: (() -> Void)?

    // MARK: - Initialization

    override init() {
        super.init()
        setupHUD()
    }

    required init?(coder aDecoder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    // MARK: - Setup

    private func setupHUD() {
        let margin = UIConstants.hudMargin

        // Lives (hearts) - top left
        setupLivesDisplay(x: -ScreenSize.maxDimension/2 + margin,
                         y: ScreenSize.minDimension/2 - margin)

        // Coins - top right
        coinsLabel = SKLabelNode.createLabel(text: "🪙 0", fontSize: 24, color: .white)
        coinsLabel.horizontalAlignmentMode = .right
        coinsLabel.position = CGPoint(
            x: ScreenSize.maxDimension/2 - margin,
            y: ScreenSize.minDimension/2 - margin
        )
        coinsLabel.addOutline()
        addChild(coinsLabel)

        // Stars - below coins
        starsLabel = SKLabelNode.createLabel(text: "⭐ 0/3", fontSize: 24, color: .white)
        starsLabel.horizontalAlignmentMode = .right
        starsLabel.position = CGPoint(
            x: ScreenSize.maxDimension/2 - margin,
            y: ScreenSize.minDimension/2 - margin - 40
        )
        starsLabel.addOutline()
        addChild(starsLabel)

        // Pause button - top center
        setupPauseButton()
    }

    private func setupLivesDisplay(x: CGFloat, y: CGFloat) {
        let heartSize = CGSize(width: 30, height: 30)
        let spacing: CGFloat = 35

        for i in 0..<GameConstants.playerStartingLives {
            let heart = SKSpriteNode(color: .red, size: heartSize)
            heart.position = CGPoint(x: x + CGFloat(i) * spacing, y: y)
            addChild(heart)
            heartIcons.append(heart)
        }
    }

    private func setupPauseButton() {
        pauseButton = SKShapeNode(rectOf: CGSize(width: 60, height: 60), cornerRadius: 10)
        pauseButton.fillColor = SKColor.white.withAlphaComponent(0.3)
        pauseButton.strokeColor = .white
        pauseButton.lineWidth = 2
        pauseButton.position = CGPoint(x: 0, y: ScreenSize.minDimension/2 - 50)
        pauseButton.name = "pauseButton"

        // Pause icon (two vertical bars)
        let bar1 = SKShapeNode(rectOf: CGSize(width: 8, height: 30))
        bar1.fillColor = .white
        bar1.strokeColor = .clear
        bar1.position = CGPoint(x: -10, y: 0)

        let bar2 = SKShapeNode(rectOf: CGSize(width: 8, height: 30))
        bar2.fillColor = .white
        bar2.strokeColor = .clear
        bar2.position = CGPoint(x: 10, y: 0)

        pauseButton.addChild(bar1)
        pauseButton.addChild(bar2)
        addChild(pauseButton)
    }

    // MARK: - Update Methods

    func updateLives(_ lives: Int) {
        for (index, heart) in heartIcons.enumerated() {
            heart.alpha = index < lives ? 1.0 : 0.3
        }
    }

    func updateCoins(_ coins: Int) {
        coinsLabel.text = "🪙 \(coins)"
    }

    func updateStars(_ stars: Int, total: Int = 3) {
        starsLabel.text = "⭐ \(stars)/\(total)"
    }

    // MARK: - Touch Handling

    func handleTouch(at location: CGPoint) -> Bool {
        if pauseButton.contains(location) {
            // Animate button press
            let scale = SKAction.sequence([
                SKAction.scale(to: 0.9, duration: 0.05),
                SKAction.scale(to: 1.0, duration: 0.05)
            ])
            pauseButton.run(scale)

            onPause?()
            return true
        }
        return false
    }
}
