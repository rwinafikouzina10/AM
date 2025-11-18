//
//  LevelSelectScene.swift
//  Ayden and Amin's Adventure
//
//  Level selection scene
//

import SpriteKit

class LevelSelectScene: SKScene {
    private var worldButtons: [SKShapeNode] = []
    private var levelButtons: [SKShapeNode] = []
    private var selectedWorld: Int = 1

    override func didMove(to view: SKView) {
        setupScene()
    }

    private func setupScene() {
        backgroundColor = LevelConstants.World1.backgroundColor

        // Title
        let titleLabel = SKLabelNode.createLabel(text: "SELECT LEVEL", fontSize: 48, color: .white)
        titleLabel.position = CGPoint(x: size.width / 2, y: size.height - 80)
        titleLabel.addOutline()
        addChild(titleLabel)

        // World tabs
        setupWorldTabs()

        // Level grid
        setupLevelGrid()

        // Back button
        let backButton = createButton(text: "BACK", position: CGPoint(x: 120, y: 60))
        backButton.name = "back"
        addChild(backButton)

        // Stats
        let totalStars = SaveManager.shared.totalStars
        let totalCoins = SaveManager.shared.totalCoins

        let statsLabel = SKLabelNode.createLabel(
            text: "⭐ \(totalStars)  🪙 \(totalCoins)",
            fontSize: 24,
            color: .white
        )
        statsLabel.position = CGPoint(x: size.width - 120, y: size.height - 80)
        statsLabel.addOutline()
        addChild(statsLabel)
    }

    private func setupWorldTabs() {
        let worldCount = WorldInfo.allWorlds.count
        let tabWidth: CGFloat = 150
        let tabHeight: CGFloat = 50
        let spacing: CGFloat = 20
        let startX = (size.width - (CGFloat(worldCount) * (tabWidth + spacing))) / 2

        for (index, world) in WorldInfo.allWorlds.enumerated() {
            let x = startX + CGFloat(index) * (tabWidth + spacing)
            let y = size.height - 150

            let tab = SKShapeNode(rectOf: CGSize(width: tabWidth, height: tabHeight), cornerRadius: 10)
            tab.fillColor = index == 0 ? Colors.primaryBlue : SKColor.gray
            tab.strokeColor = .white
            tab.lineWidth = 2
            tab.position = CGPoint(x: x, y: y)
            tab.name = "world_\(world.id)"

            let label = SKLabelNode.createLabel(text: "World \(world.id)", fontSize: 20, color: .white)
            label.verticalAlignmentMode = .center
            tab.addChild(label)

            addChild(tab)
            worldButtons.append(tab)
        }
    }

    private func setupLevelGrid() {
        // Clear existing level buttons
        levelButtons.forEach { $0.removeFromParent() }
        levelButtons.removeAll()

        guard let world = WorldInfo.world(withId: selectedWorld) else { return }

        let columns = 5
        let buttonSize: CGFloat = ScreenSize.isIPad ? 100 : 80
        let spacing: CGFloat = ScreenSize.isIPad ? 30 : 20

        let gridWidth = CGFloat(columns) * (buttonSize + spacing)
        let startX = (size.width - gridWidth) / 2
        let startY = size.height - 300

        for level in 1...world.levelCount {
            let row = (level - 1) / columns
            let col = (level - 1) % columns

            let x = startX + CGFloat(col) * (buttonSize + spacing)
            let y = startY - CGFloat(row) * (buttonSize + spacing)

            let levelId = "W\(selectedWorld)-L\(level)"
            let isUnlocked = SaveManager.shared.isLevelUnlocked(levelId)
            let stars = SaveManager.shared.getStars(for: levelId)

            let button = createLevelButton(
                level: level,
                isUnlocked: isUnlocked,
                stars: stars,
                position: CGPoint(x: x, y: y),
                size: buttonSize
            )
            button.name = "level_\(levelId)"

            addChild(button)
            levelButtons.append(button)
        }
    }

    private func createLevelButton(level: Int, isUnlocked: Bool, stars: Int, position: CGPoint, size: CGFloat) -> SKShapeNode {
        let button = SKShapeNode(rectOf: CGSize(width: size, height: size), cornerRadius: 15)
        button.fillColor = isUnlocked ? Colors.primaryGreen : SKColor.gray
        button.strokeColor = .white
        button.lineWidth = 3
        button.position = position

        // Level number
        let label = SKLabelNode.createLabel(
            text: "\(level)",
            fontSize: 32,
            color: isUnlocked ? .white : SKColor.darkGray
        )
        label.position = CGPoint(x: 0, y: 10)
        button.addChild(label)

        // Stars
        if isUnlocked && stars > 0 {
            let starsLabel = SKLabelNode.createLabel(text: String(repeating: "⭐", count: stars), fontSize: 16, color: .white)
            starsLabel.position = CGPoint(x: 0, y: -20)
            button.addChild(starsLabel)
        }

        // Lock icon for locked levels
        if !isUnlocked {
            let lockLabel = SKLabelNode.createLabel(text: "🔒", fontSize: 24, color: .white)
            lockLabel.position = CGPoint(x: 0, y: -20)
            button.addChild(lockLabel)
        }

        return button
    }

    private func createButton(text: String, position: CGPoint) -> SKShapeNode {
        let button = SKShapeNode(
            rectOf: CGSize(width: 180, height: 50),
            cornerRadius: 15
        )
        button.fillColor = Colors.primaryBlue
        button.strokeColor = .white
        button.lineWidth = 3
        button.position = position

        let label = SKLabelNode.createLabel(text: text, fontSize: 24, color: .white)
        label.verticalAlignmentMode = .center
        button.addChild(label)

        return button
    }

    override func touchesBegan(_ touches: Set<UITouch>, with event: UIEvent?) {
        guard let touch = touches.first else { return }
        let location = touch.location(in: self)
        let touchedNode = atPoint(location)

        // Check world tabs
        for (index, tab) in worldButtons.enumerated() {
            if tab.contains(location) {
                selectWorld(index + 1)
                return
            }
        }

        // Check level buttons
        if let name = touchedNode.name ?? touchedNode.parent?.name,
           name.starts(with: "level_") {
            let levelId = String(name.dropFirst(6))
            if SaveManager.shared.isLevelUnlocked(levelId) {
                startLevel(levelId)
            }
            return
        }

        // Check back button
        if let name = touchedNode.name ?? touchedNode.parent?.name, name == "back" {
            goBack()
        }
    }

    private func selectWorld(_ worldId: Int) {
        guard worldId != selectedWorld else { return }

        selectedWorld = worldId

        // Update tab colors
        for (index, tab) in worldButtons.enumerated() {
            tab.fillColor = (index + 1) == worldId ? Colors.primaryBlue : SKColor.gray
        }

        // Update background color
        if let world = WorldInfo.world(withId: worldId) {
            switch world.backgroundColor {
            case "skyBlue":
                backgroundColor = LevelConstants.World1.backgroundColor
            case "pink":
                backgroundColor = LevelConstants.World2.backgroundColor
            case "oceanBlue":
                backgroundColor = LevelConstants.World3.backgroundColor
            default:
                break
            }
        }

        setupLevelGrid()
        AudioManager.shared.playButtonSound()
    }

    private func startLevel(_ levelId: String) {
        AudioManager.shared.playButtonSound()
        SaveManager.shared.currentLevelId = levelId
        GameStateManager.shared.transitionToGame(levelId: levelId, from: self)
    }

    private func goBack() {
        AudioManager.shared.playButtonSound()
        GameStateManager.shared.transitionToMainMenu(from: self)
    }
}
