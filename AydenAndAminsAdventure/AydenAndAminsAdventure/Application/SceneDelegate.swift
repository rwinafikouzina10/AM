//
//  SceneDelegate.swift
//  Ayden and Amin's Adventure
//
//  Scene delegate for iOS 13+
//

import UIKit
import SpriteKit

@available(iOS 13.0, *)
class SceneDelegate: UIResponder, UIWindowSceneDelegate {
    var window: UIWindow?

    func scene(_ scene: UIScene, willConnectTo session: UISceneSession, options connectionOptions: UIScene.ConnectionOptions) {
        guard let windowScene = (scene as? UIWindowScene) else { return }

        // Create window
        let window = UIWindow(windowScene: windowScene)

        // Create view controller
        let viewController = GameViewController()

        window.rootViewController = viewController
        self.window = window
        window.makeKeyAndVisible()

        // Force landscape
        windowScene.requestGeometryUpdate(.iOS(interfaceOrientations: .landscape))
    }

    func sceneDidDisconnect(_ scene: UIScene) {
        SaveManager.shared.save()
    }

    func sceneDidBecomeActive(_ scene: UIScene) {
        if GameStateManager.shared.currentState == .playing {
            AudioManager.shared.resumeBackgroundMusic()
        }
    }

    func sceneWillResignActive(_ scene: UIScene) {
        GameStateManager.shared.changeState(to: .paused)
    }

    func sceneWillEnterForeground(_ scene: UIScene) {
    }

    func sceneDidEnterBackground(_ scene: UIScene) {
        SaveManager.shared.save()
        GameStateManager.shared.endGameSession()
    }
}
