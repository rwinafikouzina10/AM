//
//  MainMenuScene.swift
//  Ayden and Amin's Adventure
//
//  Main menu scene
//

import SpriteKit

class MainMenuScene: SKScene {
    private var playButton: SKShapeNode!
    private var levelSelectButton: SKShapeNode!
    private var settingsButton: SKShapeNode!

    override func didMove(to view: SKView) {
        setupScene()
        GameStateManager.shared.changeState(to: .mainMenu)
    }

    private func setupScene() {
        backgroundColor = LevelConstants.World1.backgroundColor

        // Title
        let titleLabel = SKLabelNode.createLabel(
            text: "Ayden Moussa\nand Amin's Adventure",
            fontSize: ScreenSize.isIPad ? 64 : 48,
            color: .white
        )
        titleLabel.numberOfLines = 2
        titleLabel.position = CGPoint(x: size.width / 2, y: size.height * 0.7)
        titleLabel.addOutline(width: 4)
        addChild(titleLabel)

        // Character sprites (placeholders)
        let ayden = SKSpriteNode(color: Colors.primaryBlue, size: CGSize(width: 80, height: 100))
        ayden.position = CGPoint(x: size.width / 2 - 60, y: size.height * 0.5)
        addChild(ayden)

        let amin = SKSpriteNode(color: Colors.primaryGreen, size: CGSize(width: 70, height: 90))
        amin.position = CGPoint(x: size.width / 2 + 60, y: size.height * 0.5)
        addChild(amin)

        // Bounce animation for characters
        let bounce = SKAction.sequence([
            SKAction.moveBy(x: 0, y: 20, duration: 0.5),
            SKAction.moveBy(x: 0, y: -20, duration: 0.5)
        ])
        ayden.run(SKAction.repeatForever(bounce))
        amin.run(SKAction.repeatForever(bounce))

        // Buttons
        let buttonY = size.height * 0.3
        let buttonSpacing: CGFloat = UIConstants.menuButtonHeight + 20

        playButton = createButton(
            text: "PLAY",
            position: CGPoint(x: size.width / 2, y: buttonY)
        )
        addChild(playButton)

        levelSelectButton = createButton(
            text: "LEVEL SELECT",
            position: CGPoint(x: size.width / 2, y: buttonY - buttonSpacing)
        )
        addChild(levelSelectButton)

        settingsButton = createButton(
            text: "SETTINGS",
            position: CGPoint(x: size.width / 2, y: buttonY - buttonSpacing * 2)
        )
        addChild(settingsButton)

        // Version label
        let versionLabel = SKLabelNode.createLabel(text: "v1.0", fontSize: 16, color: .white)
        versionLabel.position = CGPoint(x: size.width - 40, y: 20)
        versionLabel.alpha = 0.5
        addChild(versionLabel)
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
        button.name = text.lowercased().replacingOccurrences(of: " ", with: "_")

        let label = SKLabelNode.createLabel(text: text, fontSize: 28, color: .white)
        label.verticalAlignmentMode = .center
        button.addChild(label)

        return button
    }

    override func touchesBegan(_ touches: Set<UITouch>, with event: UIEvent?) {
        guard let touch = touches.first else { return }
        let location = touch.location(in: self)

        if playButton.contains(location) {
            animateButton(playButton) { [weak self] in
                self?.startGame()
            }
        } else if levelSelectButton.contains(location) {
            animateButton(levelSelectButton) { [weak self] in
                self?.showLevelSelect()
            }
        } else if settingsButton.contains(location) {
            animateButton(settingsButton) { [weak self] in
                self?.showSettings()
            }
        }
    }

    private func animateButton(_ button: SKShapeNode, completion: @escaping () -> Void) {
        AudioManager.shared.playButtonSound()

        let scale = SKAction.sequence([
            SKAction.scale(to: 0.9, duration: 0.1),
            SKAction.scale(to: 1.0, duration: 0.1)
        ])
        button.run(scale) {
            completion()
        }
    }

    private func startGame() {
        let levelId = SaveManager.shared.currentLevelId
        GameStateManager.shared.transitionToGame(levelId: levelId, from: self)
    }

    private func showLevelSelect() {
        GameStateManager.shared.transitionToLevelSelect(from: self)
    }

    private func showSettings() {
        let settingsScene = SettingsScene(size: size)
        let transition = SKTransition.fade(withDuration: 0.3)
        view?.presentScene(settingsScene, transition: transition)
    }
}
