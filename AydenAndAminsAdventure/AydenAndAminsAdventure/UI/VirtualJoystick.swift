//
//  VirtualJoystick.swift
//  Ayden and Amin's Adventure
//
//  Virtual joystick for player movement
//

import Foundation
import SpriteKit

class VirtualJoystick: SKNode {
    private var baseNode: SKShapeNode!
    private var handleNode: SKShapeNode!

    private let baseRadius: CGFloat = UIConstants.joystickRadius
    private let handleRadius: CGFloat = UIConstants.joystickHandleRadius

    private var isTracking: Bool = false
    private var currentTouch: UITouch?

    var onMove: ((CGFloat) -> Void)?  // -1 to 1
    var onRelease: (() -> Void)?

    // MARK: - Initialization

    override init() {
        super.init()
        setupJoystick()
    }

    required init?(coder aDecoder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    // MARK: - Setup

    private func setupJoystick() {
        isUserInteractionEnabled = true

        // Base circle
        baseNode = SKShapeNode(circleOfRadius: baseRadius)
        baseNode.fillColor = Colors.joystickBase
        baseNode.strokeColor = .clear
        baseNode.zPosition = 0
        addChild(baseNode)

        // Handle circle
        handleNode = SKShapeNode(circleOfRadius: handleRadius)
        handleNode.fillColor = Colors.joystickHandle
        handleNode.strokeColor = .white
        handleNode.lineWidth = 2
        handleNode.zPosition = 1
        addChild(handleNode)

        // Start hidden or semi-transparent
        alpha = 0.6
    }

    // MARK: - Touch Handling

    override func touchesBegan(_ touches: Set<UITouch>, with event: UIEvent?) {
        guard let touch = touches.first else { return }

        isTracking = true
        currentTouch = touch
        alpha = 1.0
        updateHandle(touch: touch)
    }

    override func touchesMoved(_ touches: Set<UITouch>, with event: UIEvent?) {
        guard isTracking, let touch = touches.first else { return }
        updateHandle(touch: touch)
    }

    override func touchesEnded(_ touches: Set<UITouch>, with event: UIEvent?) {
        guard touches.contains(where: { $0 == currentTouch }) else { return }
        resetHandle()
    }

    override func touchesCancelled(_ touches: Set<UITouch>, with event: UIEvent?) {
        guard touches.contains(where: { $0 == currentTouch }) else { return }
        resetHandle()
    }

    // MARK: - Handle Movement

    private func updateHandle(touch: UITouch) {
        let touchLocation = touch.location(in: self)

        // Calculate offset from center
        let dx = touchLocation.x
        let dy = touchLocation.y
        let distance = sqrt(dx * dx + dy * dy)

        // Clamp to base radius
        let maxDistance = baseRadius - handleRadius
        if distance > maxDistance {
            let angle = atan2(dy, dx)
            handleNode.position = CGPoint(
                x: cos(angle) * maxDistance,
                y: sin(angle) * maxDistance
            )
        } else {
            handleNode.position = touchLocation
        }

        // Calculate horizontal input (-1 to 1)
        let normalizedX = handleNode.position.x / maxDistance
        onMove?(normalizedX)
    }

    private func resetHandle() {
        isTracking = false
        currentTouch = nil

        let moveBack = SKAction.move(to: .zero, duration: 0.1)
        handleNode.run(moveBack)

        alpha = 0.6

        onRelease?()
    }
}
