//
//  PauseScene.swift
//  Ayden and Amin's Adventure
//
//  Pause overlay scene
//

import SpriteKit

class PauseScene: SKScene {
    weak var gameScene: GameScene?

    init(size: CGSize, gameScene: GameScene) {
        self.gameScene = gameScene
        super.init(size: size)
    }

    required init?(coder aDecoder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    override func didMove(to view: SKView) {
        setupScene()
    }

    private func setupScene() {
        backgroundColor = .clear

        // Semi-transparent overlay
        let overlay = SKSpriteNode(color: Colors.pauseOverlay, size: size)
        overlay.position = CGPoint(x: size.width / 2, y: size.height / 2)
        overlay.zPosition = 0
        addChild(overlay)

        // Pause label
        let pauseLabel = SKLabelNode.createLabel(text: "PAUSED", fontSize: 64, color: .white)
        pauseLabel.position = CGPoint(x: size.width / 2, y: size.height * 0.7)
        pauseLabel.addOutline()
        addChild(pauseLabel)

        // Buttons
        let buttonY = size.height / 2
        let buttonSpacing: CGFloat = 80

        let resumeButton = createButton(text: "RESUME", position: CGPoint(x: size.width / 2, y: buttonY))
        resumeButton.name = "resume"
        addChild(resumeButton)

        let restartButton = createButton(text: "RESTART", position: CGPoint(x: size.width / 2, y: buttonY - buttonSpacing))
        restartButton.name = "restart"
        addChild(restartButton)

        let menuButton = createButton(text: "MAIN MENU", position: CGPoint(x: size.width / 2, y: buttonY - buttonSpacing * 2))
        menuButton.name = "menu"
        addChild(menuButton)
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
        case "resume":
            gameScene?.resumeGame()
            view?.presentScene(gameScene)
        case "restart":
            GameStateManager.shared.restartCurrentLevel(from: self)
        case "menu":
            GameStateManager.shared.transitionToMainMenu(from: self)
        default:
            break
        }
    }
}
