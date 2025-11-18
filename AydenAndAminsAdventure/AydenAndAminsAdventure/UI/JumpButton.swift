//
//  JumpButton.swift
//  Ayden and Amin's Adventure
//
//  Jump button for player
//

import Foundation
import SpriteKit

class JumpButton: SKNode {
    private var buttonNode: SKShapeNode!
    private var labelNode: SKLabelNode!

    private let radius: CGFloat = UIConstants.jumpButtonRadius
    private var isPressed: Bool = false
    private var currentTouch: UITouch?

    var onPress: (() -> Void)?
    var onRelease: (() -> Void)?

    // MARK: - Initialization

    override init() {
        super.init()
        setupButton()
    }

    required init?(coder aDecoder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    // MARK: - Setup

    private func setupButton() {
        isUserInteractionEnabled = true

        // Button circle
        buttonNode = SKShapeNode(circleOfRadius: radius)
        buttonNode.fillColor = Colors.jumpButton
        buttonNode.strokeColor = .white
        buttonNode.lineWidth = 3
        buttonNode.zPosition = 0
        addChild(buttonNode)

        // Label
        labelNode = SKLabelNode.createLabel(text: "↑", fontSize: 40, color: .white)
        labelNode.verticalAlignmentMode = .center
        labelNode.zPosition = 1
        addChild(labelNode)

        alpha = 0.6
    }

    // MARK: - Touch Handling

    override func touchesBegan(_ touches: Set<UITouch>, with event: UIEvent?) {
        guard let touch = touches.first else { return }

        isPressed = true
        currentTouch = touch
        alpha = 1.0
        setScale(0.9)

        onPress?()
    }

    override func touchesEnded(_ touches: Set<UITouch>, with event: UIEvent?) {
        guard touches.contains(where: { $0 == currentTouch }) else { return }
        releaseButton()
    }

    override func touchesCancelled(_ touches: Set<UITouch>, with event: UIEvent?) {
        guard touches.contains(where: { $0 == currentTouch }) else { return }
        releaseButton()
    }

    private func releaseButton() {
        isPressed = false
        currentTouch = nil
        alpha = 0.6
        setScale(1.0)

        onRelease?()
    }
}
