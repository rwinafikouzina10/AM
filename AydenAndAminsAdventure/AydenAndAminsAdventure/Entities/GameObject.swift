//
//  GameObject.swift
//  Ayden and Amin's Adventure
//
//  Base class for all game objects with component system
//

import Foundation
import SpriteKit

class GameObject: SKSpriteNode {
    private var components: [Component] = []

    // MARK: - Initialization

    override init(texture: SKTexture?, color: UIColor, size: CGSize) {
        super.init(texture: texture, color: color, size: size)
    }

    required init?(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)
    }

    // MARK: - Component Management

    func addComponent(_ component: Component) {
        components.append(component)
        component.gameObject = self
    }

    func getComponent<T: Component>() -> T? {
        return components.first(where: { $0 is T }) as? T
    }

    func removeComponent<T: Component>(_ type: T.Type) {
        components.removeAll(where: { $0 is T })
    }

    func hasComponent<T: Component>(_ type: T.Type) -> Bool {
        return components.contains(where: { $0 is T })
    }

    // MARK: - Update

    func update(deltaTime: TimeInterval) {
        components.forEach { $0.update(deltaTime: deltaTime) }
    }

    // MARK: - Lifecycle

    func setup() {
        // Override in subclasses
    }

    func cleanup() {
        removeAllActions()
        removeAllChildren()
        components.removeAll()
    }
}
