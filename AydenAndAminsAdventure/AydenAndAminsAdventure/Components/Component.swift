//
//  Component.swift
//  Ayden and Amin's Adventure
//
//  Base component class for entity-component system
//

import Foundation
import SpriteKit

// MARK: - Base Component Protocol

protocol Component: AnyObject {
    var gameObject: GameObject? { get set }
    func update(deltaTime: TimeInterval)
}

// Default implementation
extension Component {
    func update(deltaTime: TimeInterval) {
        // Override in subclasses
    }
}
