//
//  AppDelegate.swift
//  Ayden and Amin's Adventure
//
//  Application delegate
//

import UIKit

@main
class AppDelegate: UIResponder, UIApplicationDelegate {
    var window: UIWindow?

    func application(_ application: UIApplication, didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?) -> Bool {
        // Initialize managers
        _ = SaveManager.shared
        _ = AudioManager.shared
        _ = GameStateManager.shared

        // Force landscape orientation
        if let windowScene = UIApplication.shared.connectedScenes.first as? UIWindowScene {
            windowScene.requestGeometryUpdate(.iOS(interfaceOrientations: .landscape))
        }

        return true
    }

    func applicationWillResignActive(_ application: UIApplication) {
        // Pause game when app goes to background
        GameStateManager.shared.changeState(to: .paused)
    }

    func applicationDidEnterBackground(_ application: UIApplication) {
        // Save game state
        SaveManager.shared.save()
        GameStateManager.shared.endGameSession()
    }

    func applicationWillEnterForeground(_ application: UIApplication) {
        // Resume music if needed
        if GameStateManager.shared.currentState == .playing {
            AudioManager.shared.resumeBackgroundMusic()
        }
    }

    func applicationDidBecomeActive(_ application: UIApplication) {
        // Resume game logic if needed
    }

    func applicationWillTerminate(_ application: UIApplication) {
        // Save before terminating
        SaveManager.shared.save()
        GameStateManager.shared.endGameSession()
    }

    // MARK: UISceneSession Lifecycle

    @available(iOS 13.0, *)
    func application(_ application: UIApplication, configurationForConnecting connectingSceneSession: UISceneSession, options: UIScene.ConnectionOptions) -> UISceneConfiguration {
        return UISceneConfiguration(name: "Default Configuration", sessionRole: connectingSceneSession.role)
    }

    @available(iOS 13.0, *)
    func application(_ application: UIApplication, didDiscardSceneSessions sceneSessions: Set<UISceneSession>) {
    }

    // Force landscape orientation
    func application(_ application: UIApplication, supportedInterfaceOrientationsFor window: UIWindow?) -> UIInterfaceOrientationMask {
        return .landscape
    }
}
