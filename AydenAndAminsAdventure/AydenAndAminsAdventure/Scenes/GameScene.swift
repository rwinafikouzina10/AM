//
//  GameScene.swift
//  Ayden and Amin's Adventure
//
//  Main game scene where gameplay happens
//

import SpriteKit
import GameplayKit

class GameScene: SKScene, SKPhysicsContactDelegate {
    // Level data
    let levelData: LevelData

    // Player
    private var player: Player!

    // Game objects
    private var platforms: [Platform] = []
    private var enemies: [Enemy] = []
    private var collectibles: [Collectible] = []

    // UI
    private var joystick: VirtualJoystick!
    private var jumpButton: JumpButton!
    private var hud: HUD!

    // Camera
    private var gameCamera: SKCameraNode!
    private var cameraTarget: SKNode?

    // Game state
    private var isPaused: Bool = false
    private var levelStartTime: Date = Date()
    private var lastUpdateTime: TimeInterval = 0

    // Checkpoints
    private var lastCheckpoint: CGPoint
    private var reachedCheckpoints: Set<Int> = []

    // MARK: - Initialization

    init(size: CGSize, levelData: LevelData) {
        self.levelData = levelData
        self.lastCheckpoint = levelData.startPosition.cgPoint
        super.init(size: size)
    }

    required init?(coder aDecoder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    // MARK: - Scene Lifecycle

    override func didMove(to view: SKView) {
        setupScene()
        setupPhysics()
        setupCamera()
        setupPlayer()
        setupLevel()
        setupUI()
        setupNotifications()

        levelStartTime = Date()
        GameStateManager.shared.startGameSession()
    }

    override func willMove(from view: SKView) {
        removeNotifications()
        GameStateManager.shared.endGameSession()
    }

    // MARK: - Setup

    private func setupScene() {
        // Set background color based on world
        switch levelData.backgroundColor {
        case "skyBlue":
            backgroundColor = LevelConstants.World1.backgroundColor
        case "pink":
            backgroundColor = LevelConstants.World2.backgroundColor
        case "oceanBlue":
            backgroundColor = LevelConstants.World3.backgroundColor
        default:
            backgroundColor = LevelConstants.World1.backgroundColor
        }
    }

    private func setupPhysics() {
        physicsWorld.gravity = CGVector(dx: 0, dy: PhysicsConstants.gravity * 100)
        physicsWorld.contactDelegate = self
    }

    private func setupCamera() {
        gameCamera = SKCameraNode()
        camera = gameCamera
        addChild(gameCamera)
    }

    private func setupPlayer() {
        let characterType: CharacterType = SaveManager.shared.selectedCharacter == "amin" ? .amin : .ayden
        player = Player(characterType: characterType)
        player.position = levelData.startPosition.cgPoint
        player.zPosition = ZPosition.player
        player.setup()
        addChild(player)

        cameraTarget = player
    }

    private func setupLevel() {
        // Create platforms
        for platformData in levelData.platforms {
            let platform = Platform(data: platformData)
            platform.zPosition = ZPosition.platforms
            addChild(platform)
            platforms.append(platform)
        }

        // Create enemies
        for enemyData in levelData.enemies {
            let enemy = Enemy(
                type: enemyData.type,
                speed: enemyData.moveSpeed ?? PhysicsConstants.enemySpeed,
                patrolDistance: enemyData.patrolDistance ?? 200
            )
            enemy.position = enemyData.position.cgPoint
            enemy.zPosition = ZPosition.enemies
            enemy.setup()
            addChild(enemy)
            enemies.append(enemy)
        }

        // Create invisible barriers for enemies at edges
        createEnemyBarriers()

        // Create collectibles
        for collectibleData in levelData.collectibles {
            let collectible = Collectible(data: collectibleData)
            collectible.zPosition = ZPosition.collectibles
            addChild(collectible)
            collectibles.append(collectible)
        }

        // Create finish flag
        createFinishFlag()
    }

    private func createEnemyBarriers() {
        // Create invisible walls every 500 units for enemies to turn around
        let barrierCount = Int(levelData.levelWidth / 500)
        for i in 0...barrierCount {
            let x = CGFloat(i) * 500
            let barrier = SKNode()
            barrier.position = CGPoint(x: x, y: 500)

            let body = SKPhysicsBody(rectangleOf: CGSize(width: 10, height: 1000))
            body.isDynamic = false
            body.categoryBitMask = PhysicsCategory.enemyBarrier
            body.collisionBitMask = PhysicsCategory.none
            body.contactTestBitMask = PhysicsCategory.enemy
            barrier.physicsBody = body
            barrier.name = "barrier"

            addChild(barrier)
        }
    }

    private func createFinishFlag() {
        let flag = SKSpriteNode(color: Colors.primaryGreen, size: CGSize(width: 64, height: 128))
        flag.position = levelData.finishPosition.cgPoint
        flag.zPosition = ZPosition.collectibles
        flag.name = "finish"

        let body = SKPhysicsBody(rectangleOf: flag.size)
        body.isDynamic = false
        body.categoryBitMask = PhysicsCategory.finish
        body.collisionBitMask = PhysicsCategory.none
        body.contactTestBitMask = PhysicsCategory.player
        flag.physicsBody = body

        addChild(flag)

        // Wave animation
        let wave = SKAction.sequence([
            SKAction.rotate(byAngle: 0.1, duration: 0.3),
            SKAction.rotate(byAngle: -0.2, duration: 0.6),
            SKAction.rotate(byAngle: 0.1, duration: 0.3)
        ])
        flag.run(SKAction.repeatForever(wave))
    }

    private func setupUI() {
        // Virtual Joystick
        joystick = VirtualJoystick()
        joystick.position = CGPoint(
            x: -ScreenSize.maxDimension/2 + UIConstants.buttonMargin + UIConstants.joystickRadius,
            y: -ScreenSize.minDimension/2 + UIConstants.buttonMargin + UIConstants.joystickRadius
        )
        joystick.zPosition = ZPosition.hud
        joystick.onMove = { [weak self] direction in
            if direction > 0.1 {
                self?.player.moveRight(direction)
            } else if direction < -0.1 {
                self?.player.moveLeft(-direction)
            } else {
                self?.player.stopMoving()
            }
        }
        joystick.onRelease = { [weak self] in
            self?.player.stopMoving()
        }
        gameCamera.addChild(joystick)

        // Jump Button
        jumpButton = JumpButton()
        jumpButton.position = CGPoint(
            x: ScreenSize.maxDimension/2 - UIConstants.buttonMargin - UIConstants.jumpButtonRadius,
            y: -ScreenSize.minDimension/2 + UIConstants.buttonMargin + UIConstants.jumpButtonRadius
        )
        jumpButton.zPosition = ZPosition.hud
        jumpButton.onPress = { [weak self] in
            self?.player.jump()
        }
        jumpButton.onRelease = { [weak self] in
            self?.player.releaseJump()
        }
        gameCamera.addChild(jumpButton)

        // HUD
        hud = HUD()
        hud.zPosition = ZPosition.hud
        hud.onPause = { [weak self] in
            self?.pauseGame()
        }
        gameCamera.addChild(hud)

        updateHUD()
    }

    private func setupNotifications() {
        NotificationCenter.default.addObserver(
            self,
            selector: #selector(handlePlayerDied),
            name: .playerDied,
            object: nil
        )

        NotificationCenter.default.addObserver(
            self,
            selector: #selector(handleCoinCollected),
            name: .coinCollected,
            object: nil
        )

        NotificationCenter.default.addObserver(
            self,
            selector: #selector(handleStarCollected),
            name: .starCollected,
            object: nil
        )
    }

    private func removeNotifications() {
        NotificationCenter.default.removeObserver(self)
    }

    // MARK: - Update

    override func update(_ currentTime: TimeInterval) {
        guard !isPaused else { return }

        // Calculate delta time
        if lastUpdateTime == 0 {
            lastUpdateTime = currentTime
        }
        var deltaTime = currentTime - lastUpdateTime
        deltaTime = min(deltaTime, GameConstants.maxDeltaTime)
        lastUpdateTime = currentTime

        // Update game objects
        player.update(deltaTime: deltaTime)

        for enemy in enemies {
            enemy.update(deltaTime: deltaTime)
        }

        for platform in platforms {
            platform.update(deltaTime: deltaTime)
        }

        // Update camera
        updateCamera()

        // Check ground contact
        checkPlayerGrounded()
    }

    // MARK: - Camera

    private func updateCamera() {
        guard let target = cameraTarget else { return }

        let targetX = target.position.x
        let targetY = target.position.y

        // Smooth follow
        let lerpFactor: CGFloat = 0.1
        let newX = gameCamera.position.x + (targetX - gameCamera.position.x) * lerpFactor
        let newY = gameCamera.position.y + (targetY - gameCamera.position.y) * lerpFactor

        // Clamp camera to level bounds
        let minX = ScreenSize.maxDimension / 2
        let maxX = levelData.levelWidth - ScreenSize.maxDimension / 2
        let minY = ScreenSize.minDimension / 2
        let maxY = levelData.levelHeight - ScreenSize.minDimension / 2

        let clampedX = max(minX, min(maxX, newX))
        let clampedY = max(minY, min(maxY, newY))

        gameCamera.position = CGPoint(x: clampedX, y: clampedY)
    }

    // MARK: - Physics Contact

    func didBegin(_ contact: SKPhysicsContact) {
        let collision = contact.bodyA.categoryBitMask | contact.bodyB.categoryBitMask

        if collision == PhysicsCategory.player | PhysicsCategory.enemy {
            handlePlayerEnemyContact(contact)
        } else if collision == PhysicsCategory.player | PhysicsCategory.collectible {
            handlePlayerCollectibleContact(contact)
        } else if collision == PhysicsCategory.player | PhysicsCategory.finish {
            handleLevelComplete()
        } else if collision == PhysicsCategory.enemy | PhysicsCategory.enemyBarrier {
            handleEnemyBarrierContact(contact)
        }
    }

    private func handlePlayerEnemyContact(_ contact: SKPhysicsContact) {
        let playerBody = contact.bodyA.categoryBitMask == PhysicsCategory.player ? contact.bodyA : contact.bodyB
        let enemyBody = contact.bodyA.categoryBitMask == PhysicsCategory.enemy ? contact.bodyA : contact.bodyB

        guard let enemy = enemyBody.node as? Enemy else { return }

        player.handleEnemyCollision(enemy, contactPoint: contact.contactPoint)
    }

    private func handlePlayerCollectibleContact(_ contact: SKPhysicsContact) {
        let collectibleBody = contact.bodyA.categoryBitMask == PhysicsCategory.collectible ? contact.bodyA : contact.bodyB

        guard let collectible = collectibleBody.node as? Collectible else { return }
        guard !collectible.isCollected else { return }

        collectible.collect()

        switch collectible.collectibleType {
        case .coin:
            player.collectCoin()
        case .star:
            player.collectStar()
        case .heart:
            player.collectHeart()
        case .powerUpSpeed, .powerUpJump, .powerUpInvincibility:
            if let powerUp = collectible.powerUpType {
                player.activatePowerUp(powerUp)
            }
        }

        updateHUD()
    }

    private func handleEnemyBarrierContact(_ contact: SKPhysicsContact) {
        let enemyBody = contact.bodyA.categoryBitMask == PhysicsCategory.enemy ? contact.bodyA : contact.bodyB

        if let enemy = enemyBody.node as? Enemy {
            enemy.hitBarrier()
        }
    }

    // MARK: - Ground Detection

    private func checkPlayerGrounded() {
        let rayLength: CGFloat = (player.size.height / 2) + 5
        let rayStart = player.position
        let rayEnd = CGPoint(x: rayStart.x, y: rayStart.y - rayLength)

        var isGrounded = false

        physicsWorld.enumerateBodies(
            alongRayStart: rayStart,
            end: rayEnd
        ) { body, point, normal, stop in
            if body.categoryBitMask & (PhysicsCategory.ground | PhysicsCategory.platform) != 0 {
                isGrounded = true
                stop.pointee = true
            }
        }

        player.setGrounded(isGrounded)
    }

    // MARK: - Game Events

    @objc private func handlePlayerDied() {
        // Respawn at last checkpoint
        player.position = lastCheckpoint
        player.physicsBody?.velocity = .zero
        updateHUD()
    }

    @objc private func handleCoinCollected(_ notification: Notification) {
        updateHUD()
    }

    @objc private func handleStarCollected(_ notification: Notification) {
        updateHUD()
    }

    private func handleLevelComplete() {
        // Calculate completion time
        let completionTime = Date().timeIntervalSince(levelStartTime)

        // Calculate stars based on performance
        let starsEarned = calculateStars()

        // Save progress
        SaveManager.shared.completeLevel(
            levelData.id,
            stars: starsEarned,
            coins: player.coinsCollected,
            time: completionTime
        )

        // Show level complete screen
        showLevelCompleteScreen(stars: starsEarned, time: completionTime)
    }

    private func calculateStars() -> Int {
        var stars = 1  // Base star for completing

        // Star for collecting all stars
        if player.starsCollected == GameConstants.starsPerLevel {
            stars += 1
        }

        // Star for collecting most coins
        if player.coinsCollected >= Int(Double(GameConstants.coinsPerLevel) * 0.8) {
            stars += 1
        }

        return stars
    }

    private func showLevelCompleteScreen(stars: Int, time: TimeInterval) {
        isPaused = true

        let completeScene = LevelCompleteScene(
            size: size,
            levelId: levelData.id,
            stars: stars,
            coins: player.coinsCollected,
            time: time
        )

        let transition = SKTransition.fade(withDuration: 0.5)
        view?.presentScene(completeScene, transition: transition)
    }

    // MARK: - Pause/Resume

    private func pauseGame() {
        isPaused = true
        GameStateManager.shared.changeState(to: .paused)

        let pauseScene = PauseScene(size: size, gameScene: self)
        pauseScene.scaleMode = .aspectFill

        let overlay = SKScene(size: size)
        overlay.scaleMode = .aspectFill
        overlay.backgroundColor = Colors.pauseOverlay

        // We'll handle pause differently - just show a simple overlay
        showPauseOverlay()
    }

    private func showPauseOverlay() {
        let overlay = SKSpriteNode(color: Colors.pauseOverlay, size: size)
        overlay.position = gameCamera.position
        overlay.zPosition = ZPosition.pauseOverlay
        overlay.name = "pauseOverlay"
        addChild(overlay)

        let pauseLabel = SKLabelNode.createLabel(text: "PAUSED", fontSize: 48, color: .white)
        pauseLabel.position = gameCamera.position
        pauseLabel.zPosition = ZPosition.pauseOverlay + 1
        pauseLabel.name = "pauseLabel"
        pauseLabel.addOutline()
        addChild(pauseLabel)

        let resumeLabel = SKLabelNode.createLabel(text: "Tap to Resume", fontSize: 24, color: .white)
        resumeLabel.position = CGPoint(x: gameCamera.position.x, y: gameCamera.position.y - 60)
        resumeLabel.zPosition = ZPosition.pauseOverlay + 1
        resumeLabel.name = "resumeLabel"
        addChild(resumeLabel)
    }

    func resumeGame() {
        isPaused = false
        GameStateManager.shared.changeState(to: .playing)

        childNode(withName: "pauseOverlay")?.removeFromParent()
        childNode(withName: "pauseLabel")?.removeFromParent()
        childNode(withName: "resumeLabel")?.removeFromParent()
    }

    // MARK: - HUD Update

    private func updateHUD() {
        hud.updateLives(player.health)
        hud.updateCoins(player.coinsCollected)
        hud.updateStars(player.starsCollected)
    }

    // MARK: - Touch Handling

    override func touchesBegan(_ touches: Set<UITouch>, with event: UIEvent?) {
        guard let touch = touches.first else { return }
        let location = touch.location(in: gameCamera)

        // Check if HUD was touched
        if hud.handleTouch(at: location) {
            return
        }

        // If paused, resume on any touch
        if isPaused {
            resumeGame()
            return
        }
    }
}
