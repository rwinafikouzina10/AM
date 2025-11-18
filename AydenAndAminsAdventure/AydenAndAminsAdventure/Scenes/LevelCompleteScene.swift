//
//  LevelCompleteScene.swift
//  Ayden and Amin's Adventure
//
//  Level completion screen
//

import SpriteKit

class LevelCompleteScene: SKScene {
    private let levelId: String
    private let starsEarned: Int
    private let coinsCollected: Int
    private let completionTime: TimeInterval

    init(size: CGSize, levelId: String, stars: Int, coins: Int, time: TimeInterval) {
        self.levelId = levelId
        self.starsEarned = stars
        self.coinsCollected = coins
        self.completionTime = time
        super.init(size: size)
    }

    required init?(coder aDecoder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    override func didMove(to view: SKView) {
        setupScene()
    }

    private func setupScene() {
        backgroundColor = LevelConstants.World1.backgroundColor

        // Victory label
        let victoryLabel = SKLabelNode.createLabel(text: "LEVEL COMPLETE!", fontSize: 56, color: .white)
        victoryLabel.position = CGPoint(x: size.width / 2, y: size.height * 0.8)
        victoryLabel.addOutline()
        addChild(victoryLabel)

        // Stars display
        let starsY = size.height * 0.6
        displayStars(at: starsY)

        // Stats
        let statsY = size.height * 0.45
        displayStats(at: statsY)

        // Buttons
        let buttonY = size.height * 0.25
        let buttonSpacing: CGFloat = 90

        // Check if there's a next level
        if let nextLevel = LevelManager.shared.getNextLevel(after: levelId) {
            let nextButton = createButton(
                text: "NEXT LEVEL",
                position: CGPoint(x: size.width / 2, y: buttonY)
            )
            nextButton.name = "next"
            addChild(nextButton)

            let retryButton = createButton(
                text: "RETRY",
                position: CGPoint(x: size.width / 2, y: buttonY - buttonSpacing)
            )
            retryButton.name = "retry"
            addChild(retryButton)

            let menuButton = createButton(
                text: "MENU",
                position: CGPoint(x: size.width / 2, y: buttonY - buttonSpacing * 2)
            )
            menuButton.name = "menu"
            addChild(menuButton)
        } else {
            // Last level - show completion message
            let completionLabel = SKLabelNode.createLabel(
                text: "All Levels Complete!",
                fontSize: 32,
                color: Colors.starYellow
            )
            completionLabel.position = CGPoint(x: size.width / 2, y: buttonY + 50)
            completionLabel.addOutline()
            addChild(completionLabel)

            let menuButton = createButton(
                text: "MENU",
                position: CGPoint(x: size.width / 2, y: buttonY - 50)
            )
            menuButton.name = "menu"
            addChild(menuButton)
        }
    }

    private func displayStars(at y: CGFloat) {
        let starSize: CGFloat = 60
        let spacing: CGFloat = 80
        let startX = (size.width - (2 * spacing)) / 2

        for i in 0..<3 {
            let x = startX + CGFloat(i) * spacing
            let star = SKSpriteNode(color: i < starsEarned ? Colors.starYellow : SKColor.gray, size: CGSize(width: starSize, height: starSize))
            star.position = CGPoint(x: x, y: y)

            // Animate earned stars
            if i < starsEarned {
                star.setScale(0)
                let delay = Double(i) * 0.2
                let wait = SKAction.wait(forDuration: delay)
                let scaleUp = SKAction.scale(to: 1.0, duration: 0.3)
                scaleUp.timingMode = .easeOut
                let bounce = SKAction.bounce()

                star.run(SKAction.sequence([wait, scaleUp, bounce]))

                // Play sound
                run(SKAction.sequence([
                    SKAction.wait(forDuration: delay),
                    SKAction.run { AudioManager.shared.playStarSound() }
                ]))
            }

            addChild(star)
        }
    }

    private func displayStats(at y: CGFloat) {
        let coinsLabel = SKLabelNode.createLabel(
            text: "Coins: \(coinsCollected)",
            fontSize: 28,
            color: .white
        )
        coinsLabel.position = CGPoint(x: size.width / 2, y: y)
        coinsLabel.addOutline()
        addChild(coinsLabel)

        let timeLabel = SKLabelNode.createLabel(
            text: "Time: \(completionTime.formattedTime)",
            fontSize: 28,
            color: .white
        )
        timeLabel.position = CGPoint(x: size.width / 2, y: y - 40)
        timeLabel.addOutline()
        addChild(timeLabel)
    }

    private func createButton(text: String, position: CGPoint) -> SKShapeNode {
        let button = SKShapeNode(
            rectOf: CGSize(width: UIConstants.menuButtonWidth, height: UIConstants.menuButtonHeight),
            cornerRadius: 15
        )
        button.fillColor = Colors.primaryBlue
        button.strokeColor = .white
        button.lineWidth = 3
        button.position = position

        let label = SKLabelNode.createLabel(text: text, fontSize: 28, color: .white)
        label.verticalAlignmentMode = .center
        button.addChild(label)

        return button
    }

    override func touchesBegan(_ touches: Set<UITouch>, with event: UIEvent?) {
        guard let touch = touches.first else { return }
        let location = touch.location(in: self)
        let touchedNode = atPoint(location)

        guard let name = touchedNode.name ?? touchedNode.parent?.name else { return }

        AudioManager.shared.playButtonSound()

        switch name {
        case "next":
            if let nextLevel = LevelManager.shared.getNextLevel(after: levelId) {
                SaveManager.shared.currentLevelId = nextLevel
                GameStateManager.shared.transitionToGame(levelId: nextLevel, from: self)
            }
        case "retry":
            GameStateManager.shared.transitionToGame(levelId: levelId, from: self)
        case "menu":
            GameStateManager.shared.transitionToMainMenu(from: self)
        default:
            break
        }
    }
}
