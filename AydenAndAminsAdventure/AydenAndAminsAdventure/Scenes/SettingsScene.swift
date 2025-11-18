//
//  SettingsScene.swift
//  Ayden and Amin's Adventure
//
//  Settings and options screen
//

import SpriteKit

class SettingsScene: SKScene {
    private var musicVolumeBar: SKShapeNode!
    private var sfxVolumeBar: SKShapeNode!

    override func didMove(to view: SKView) {
        setupScene()
    }

    private func setupScene() {
        backgroundColor = LevelConstants.World1.backgroundColor

        // Title
        let titleLabel = SKLabelNode.createLabel(text: "SETTINGS", fontSize: 48, color: .white)
        titleLabel.position = CGPoint(x: size.width / 2, y: size.height - 80)
        titleLabel.addOutline()
        addChild(titleLabel)

        // Volume controls
        setupVolumeControls()

        // Character selection
        setupCharacterSelection()

        // Reset progress button
        let resetButton = createButton(
            text: "Reset Progress",
            position: CGPoint(x: size.width / 2, y: 200),
            color: Colors.warningRed
        )
        resetButton.name = "reset"
        addChild(resetButton)

        // Back button
        let backButton = createButton(
            text: "BACK",
            position: CGPoint(x: size.width / 2, y: 100)
        )
        backButton.name = "back"
        addChild(backButton)
    }

    private func setupVolumeControls() {
        let startY = size.height - 200
        let labelX = size.width / 2 - 100
        let barX = size.width / 2 + 50

        // Music volume
        let musicLabel = SKLabelNode.createLabel(text: "Music", fontSize: 28, color: .white)
        musicLabel.position = CGPoint(x: labelX, y: startY)
        musicLabel.horizontalAlignmentMode = .right
        addChild(musicLabel)

        musicVolumeBar = createVolumeBar(position: CGPoint(x: barX, y: startY))
        musicVolumeBar.name = "music_volume"
        updateVolumeBar(musicVolumeBar, volume: SaveManager.shared.musicVolume)
        addChild(musicVolumeBar)

        // SFX volume
        let sfxLabel = SKLabelNode.createLabel(text: "SFX", fontSize: 28, color: .white)
        sfxLabel.position = CGPoint(x: labelX, y: startY - 60)
        sfxLabel.horizontalAlignmentMode = .right
        addChild(sfxLabel)

        sfxVolumeBar = createVolumeBar(position: CGPoint(x: barX, y: startY - 60))
        sfxVolumeBar.name = "sfx_volume"
        updateVolumeBar(sfxVolumeBar, volume: SaveManager.shared.sfxVolume)
        addChild(sfxVolumeBar)
    }

    private func createVolumeBar(position: CGPoint) -> SKShapeNode {
        let bar = SKShapeNode(rectOf: CGSize(width: 200, height: 30), cornerRadius: 5)
        bar.fillColor = SKColor.gray
        bar.strokeColor = .white
        bar.lineWidth = 2
        bar.position = position
        return bar
    }

    private func updateVolumeBar(_ bar: SKShapeNode, volume: Float) {
        // Remove old fill
        bar.removeChildren(in: [bar.children.first(where: { $0.name == "fill" })] as [SKNode])

        // Add new fill
        let fillWidth = CGFloat(volume) * 200
        let fill = SKSpriteNode(color: Colors.primaryGreen, size: CGSize(width: fillWidth, height: 30))
        fill.position = CGPoint(x: -100 + fillWidth / 2, y: 0)
        fill.name = "fill"
        bar.addChild(fill)
    }

    private func setupCharacterSelection() {
        let y = size.height - 400

        let label = SKLabelNode.createLabel(text: "Character", fontSize: 28, color: .white)
        label.position = CGPoint(x: size.width / 2, y: y + 60)
        addChild(label)

        // Ayden button
        let aydenButton = SKShapeNode(rectOf: CGSize(width: 120, height: 140), cornerRadius: 10)
        aydenButton.fillColor = Colors.primaryBlue
        aydenButton.strokeColor = .white
        aydenButton.lineWidth = 3
        aydenButton.position = CGPoint(x: size.width / 2 - 80, y: y - 30)
        aydenButton.name = "character_ayden"

        let aydenSprite = SKSpriteNode(color: Colors.primaryBlue, size: CGSize(width: 48, height: 64))
        aydenSprite.position = CGPoint(x: 0, y: 10)
        aydenButton.addChild(aydenSprite)

        let aydenLabel = SKLabelNode.createLabel(text: "Ayden", fontSize: 18, color: .white)
        aydenLabel.position = CGPoint(x: 0, y: -50)
        aydenButton.addChild(aydenLabel)

        addChild(aydenButton)

        // Amin button
        let aminButton = SKShapeNode(rectOf: CGSize(width: 120, height: 140), cornerRadius: 10)
        aminButton.fillColor = Colors.primaryGreen
        aminButton.strokeColor = .white
        aminButton.lineWidth = 3
        aminButton.position = CGPoint(x: size.width / 2 + 80, y: y - 30)
        aminButton.name = "character_amin"

        let aminSprite = SKSpriteNode(color: Colors.primaryGreen, size: CGSize(width: 40, height: 56))
        aminSprite.position = CGPoint(x: 0, y: 10)
        aminButton.addChild(aminSprite)

        let aminLabel = SKLabelNode.createLabel(text: "Amin", fontSize: 18, color: .white)
        aminLabel.position = CGPoint(x: 0, y: -50)
        aminButton.addChild(aminLabel)

        // Lock if not unlocked
        if !SaveManager.shared.isCharacterUnlocked("amin") {
            aminButton.alpha = 0.5
            let lock = SKLabelNode.createLabel(text: "🔒", fontSize: 32, color: .white)
            lock.position = CGPoint(x: 0, y: 10)
            aminButton.addChild(lock)
        }

        addChild(aminButton)

        // Highlight selected character
        updateCharacterSelection()
    }

    private func updateCharacterSelection() {
        let selected = SaveManager.shared.selectedCharacter

        if let aydenButton = childNode(withName: "character_ayden") as? SKShapeNode {
            aydenButton.lineWidth = selected == "ayden" ? 5 : 3
        }

        if let aminButton = childNode(withName: "character_amin") as? SKShapeNode {
            aminButton.lineWidth = selected == "amin" ? 5 : 3
        }
    }

    private func createButton(text: String, position: CGPoint, color: SKColor = Colors.primaryBlue) -> SKShapeNode {
        let button = SKShapeNode(
            rectOf: CGSize(width: UIConstants.menuButtonWidth, height: UIConstants.menuButtonHeight),
            cornerRadius: 15
        )
        button.fillColor = color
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

        if name == "back" {
            goBack()
        } else if name == "reset" {
            showResetConfirmation()
        } else if name.starts(with: "character_") {
            let character = String(name.dropFirst(10))
            selectCharacter(character)
        }
    }

    private func selectCharacter(_ character: String) {
        if character == "amin" && !SaveManager.shared.isCharacterUnlocked("amin") {
            return
        }

        SaveManager.shared.selectedCharacter = character
        updateCharacterSelection()
        AudioManager.shared.playButtonSound()
    }

    private func showResetConfirmation() {
        // Simple confirmation - in production would show a proper dialog
        SaveManager.shared.resetAllProgress()
        AudioManager.shared.playButtonSound()

        let confirmLabel = SKLabelNode.createLabel(text: "Progress Reset!", fontSize: 24, color: Colors.warningRed)
        confirmLabel.position = CGPoint(x: size.width / 2, y: 250)
        confirmLabel.addOutline()
        addChild(confirmLabel)

        let fadeOut = SKAction.sequence([
            SKAction.wait(forDuration: 2),
            SKAction.fadeOut(withDuration: 0.5),
            SKAction.removeFromParent()
        ])
        confirmLabel.run(fadeOut)
    }

    private func goBack() {
        AudioManager.shared.playButtonSound()
        GameStateManager.shared.transitionToMainMenu(from: self)
    }
}
