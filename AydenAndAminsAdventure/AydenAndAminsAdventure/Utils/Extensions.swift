//
//  Extensions.swift
//  Ayden and Amin's Adventure
//
//  Useful extensions for common types
//

import Foundation
import SpriteKit
import CoreGraphics

// MARK: - CGPoint Extensions

extension CGPoint {
    /// Calculate distance to another point
    func distance(to point: CGPoint) -> CGFloat {
        let dx = point.x - x
        let dy = point.y - y
        return sqrt(dx * dx + dy * dy)
    }

    /// Linear interpolation between two points
    func lerp(to point: CGPoint, factor: CGFloat) -> CGPoint {
        let clampedFactor = max(0, min(1, factor))
        return CGPoint(
            x: x + (point.x - x) * clampedFactor,
            y: y + (point.y - y) * clampedFactor
        )
    }

    /// Add two points
    static func + (left: CGPoint, right: CGPoint) -> CGPoint {
        return CGPoint(x: left.x + right.x, y: left.y + right.y)
    }

    /// Subtract two points
    static func - (left: CGPoint, right: CGPoint) -> CGPoint {
        return CGPoint(x: left.x - right.x, y: left.y - right.y)
    }

    /// Multiply point by scalar
    static func * (point: CGPoint, scalar: CGFloat) -> CGPoint {
        return CGPoint(x: point.x * scalar, y: point.y * scalar)
    }
}

// MARK: - CGVector Extensions

extension CGVector {
    /// Length of the vector
    var length: CGFloat {
        return sqrt(dx * dx + dy * dy)
    }

    /// Normalized vector (length = 1)
    var normalized: CGVector {
        let len = length
        return len > 0 ? CGVector(dx: dx / len, dy: dy / len) : .zero
    }

    /// Create vector from angle
    init(angle: CGFloat, length: CGFloat = 1) {
        self.init(dx: cos(angle) * length, dy: sin(angle) * length)
    }
}

// MARK: - SKNode Extensions

extension SKNode {
    /// Find first child node of specific type
    func childNode<T: SKNode>(ofType type: T.Type) -> T? {
        return children.first(where: { $0 is T }) as? T
    }

    /// Find all child nodes of specific type
    func childNodes<T: SKNode>(ofType type: T.Type) -> [T] {
        return children.compactMap { $0 as? T }
    }

    /// Remove all children of specific type
    func removeChildren<T: SKNode>(ofType type: T.Type) {
        children.filter { $0 is T }.forEach { $0.removeFromParent() }
    }

    /// Run action with completion
    func run(_ action: SKAction, completion: @escaping () -> Void) {
        run(SKAction.sequence([action, SKAction.run(completion)]))
    }
}

// MARK: - SKSpriteNode Extensions

extension SKSpriteNode {
    /// Create sprite node with color and size
    convenience init(color: SKColor, size: CGSize, cornerRadius: CGFloat = 0) {
        if cornerRadius > 0 {
            let texture = SKTexture(image: UIImage.roundedRect(size: size, color: UIColor(color), radius: cornerRadius))
            self.init(texture: texture, color: .clear, size: size)
        } else {
            self.init(color: color, size: size)
        }
    }

    /// Flash the sprite (for damage effect)
    func flash(duration: TimeInterval = 0.1, repeatCount: Int = 3) {
        let fadeOut = SKAction.fadeAlpha(to: 0.3, duration: duration)
        let fadeIn = SKAction.fadeAlpha(to: 1.0, duration: duration)
        let sequence = SKAction.sequence([fadeOut, fadeIn])
        run(SKAction.repeat(sequence, count: repeatCount))
    }

    /// Pulse animation (for collectibles)
    func pulse(scale: CGFloat = 1.2, duration: TimeInterval = 0.5) {
        let scaleUp = SKAction.scale(to: scale, duration: duration)
        let scaleDown = SKAction.scale(to: 1.0, duration: duration)
        let sequence = SKAction.sequence([scaleUp, scaleDown])
        run(SKAction.repeatForever(sequence))
    }
}

// MARK: - SKLabelNode Extensions

extension SKLabelNode {
    /// Create label with common styling
    static func createLabel(text: String, fontSize: CGFloat, color: SKColor = .white) -> SKLabelNode {
        let label = SKLabelNode(fontNamed: "Arial-BoldMT")
        label.text = text
        label.fontSize = fontSize
        label.fontColor = color
        label.verticalAlignmentMode = .center
        label.horizontalAlignmentMode = .center
        return label
    }

    /// Add outline effect
    func addOutline(color: SKColor = .black, width: CGFloat = 2) {
        guard let text = text else { return }

        let outline = SKLabelNode(fontNamed: fontName)
        outline.text = text
        outline.fontSize = fontSize
        outline.fontColor = color
        outline.position = .zero
        outline.zPosition = -1

        // Create multiple outline layers for thickness
        for x in -Int(width)...Int(width) {
            for y in -Int(width)...Int(width) {
                if x != 0 || y != 0 {
                    let layer = outline.copy() as! SKLabelNode
                    layer.position = CGPoint(x: CGFloat(x), y: CGFloat(y))
                    addChild(layer)
                }
            }
        }
    }
}

// MARK: - UIImage Extensions

extension UIImage {
    /// Create rounded rectangle image
    static func roundedRect(size: CGSize, color: UIColor, radius: CGFloat) -> UIImage {
        let rect = CGRect(origin: .zero, size: size)
        UIGraphicsBeginImageContextWithOptions(size, false, 0)
        let context = UIGraphicsGetCurrentContext()!

        context.setFillColor(color.cgColor)
        let path = UIBezierPath(roundedRect: rect, cornerRadius: radius)
        path.fill()

        let image = UIGraphicsGetImageFromCurrentImageContext()!
        UIGraphicsEndImageContext()
        return image
    }

    /// Create circle image
    static func circle(radius: CGFloat, color: UIColor) -> UIImage {
        let size = CGSize(width: radius * 2, height: radius * 2)
        UIGraphicsBeginImageContextWithOptions(size, false, 0)
        let context = UIGraphicsGetCurrentContext()!

        context.setFillColor(color.cgColor)
        context.fillEllipse(in: CGRect(origin: .zero, size: size))

        let image = UIGraphicsGetImageFromCurrentImageContext()!
        UIGraphicsEndImageContext()
        return image
    }
}

// MARK: - Array Extensions

extension Array {
    /// Safe subscript access
    subscript(safe index: Int) -> Element? {
        return indices.contains(index) ? self[index] : nil
    }
}

// MARK: - TimeInterval Extensions

extension TimeInterval {
    /// Convert to formatted string (MM:SS)
    var formattedTime: String {
        let minutes = Int(self) / 60
        let seconds = Int(self) % 60
        return String(format: "%02d:%02d", minutes, seconds)
    }
}

// MARK: - Int Extensions

extension Int {
    /// Format as score with leading zeros
    func formattedScore(digits: Int = 6) -> String {
        return String(format: "%0\(digits)d", self)
    }
}

// MARK: - CGFloat Extensions

extension CGFloat {
    /// Clamp value between min and max
    func clamped(min: CGFloat, max: CGFloat) -> CGFloat {
        return Swift.max(min, Swift.min(max, self))
    }

    /// Convert degrees to radians
    var degreesToRadians: CGFloat {
        return self * .pi / 180
    }

    /// Convert radians to degrees
    var radiansToDegrees: CGFloat {
        return self * 180 / .pi
    }
}

// MARK: - SKAction Extensions

extension SKAction {
    /// Create a shake action
    static func shake(duration: TimeInterval, amount: CGFloat = 10) -> SKAction {
        let numberOfShakes = 10
        let shakeDuration = duration / Double(numberOfShakes * 2)

        var actions: [SKAction] = []
        for _ in 0..<numberOfShakes {
            let moveX = CGFloat.random(in: -amount...amount)
            let moveY = CGFloat.random(in: -amount...amount)
            let move = SKAction.moveBy(x: moveX, y: moveY, duration: shakeDuration)
            let moveBack = move.reversed()
            actions.append(move)
            actions.append(moveBack)
        }

        return SKAction.sequence(actions)
    }

    /// Create a bounce action
    static func bounce(scale: CGFloat = 1.2, duration: TimeInterval = 0.2) -> SKAction {
        let scaleUp = SKAction.scale(to: scale, duration: duration / 2)
        scaleUp.timingMode = .easeOut
        let scaleDown = SKAction.scale(to: 1.0, duration: duration / 2)
        scaleDown.timingMode = .easeIn
        return SKAction.sequence([scaleUp, scaleDown])
    }
}
