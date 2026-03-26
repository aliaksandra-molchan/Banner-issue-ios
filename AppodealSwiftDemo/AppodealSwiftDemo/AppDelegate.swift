//
//  AppDelegate.swift
//  AppodealSwiftDemo
//
//  Copyright © 2017 appodeal. All rights reserved.
//


import UIKit
import Appodeal




@UIApplicationMain
final class AppDelegate: UIResponder, UIApplicationDelegate {
    private struct AppodealConstants {
        static let key: String = "57b1b8d81a61c0124d6990f09abf32ee7f1dd11da6479a73"
        static let adTypes: AppodealAdType = [.nativeAd, .banner]
        static let logLevel: APDLogLevel = .debug
        static let testMode: Bool = false
    }

    // ── Debug flag ────────────────────────────────────────────────────────
    /// Set to `true` to launch the banner layout debug screen instead of the
    /// normal demo flow. No storyboard is used in that path.
    private let showBannerLayoutDebug: Bool = true
    // ─────────────────────────────────────────────────────────────────────

    var window: UIWindow?

    // MARK: Controller Life Cycle
    func application(_ application: UIApplication, didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?) -> Bool {
        configureAppearance()
        initializeAppodealSDK()

        if showBannerLayoutDebug {
            let debugVC = BannerLayoutDebugViewController()
            let nav = UINavigationController(rootViewController: debugVC)
            nav.navigationBar.isHidden = true
            window = UIWindow(frame: UIScreen.main.bounds)
            window?.rootViewController = nav
            window?.makeKeyAndVisible()
        }

        return true
    }
    
 
    // MARK: Appodeal Initialization
    private func initializeAppodealSDK() {
        Appodeal.setLogLevel(AppodealConstants.logLevel)
        
        /// Test Mode
    Appodeal.setTestingEnabled(AppodealConstants.testMode)
     
        // Initialise Appodeal SDK
        Appodeal.setInitializationDelegate(self)
        Appodeal.initialize(withApiKey: AppodealConstants.key, types: AppodealConstants.adTypes)
    }
    
    // MARK: Appearance
    private func configureAppearance() {
        let navBarAttributes = [NSAttributedString.Key.foregroundColor: UIColor.clear]
        
        UINavigationBar.appearance().tintColor = .white
        UIBarButtonItem.appearance().setTitleTextAttributes(navBarAttributes, for: .normal)
        UIBarButtonItem.appearance().setTitleTextAttributes(navBarAttributes, for: .highlighted)
        
        UITabBar.appearance().tintColor = .white
        UITabBar.appearance().backgroundColor = .systemRed
        UITabBar.appearance().unselectedItemTintColor = .lightGray
    }
}

extension AppDelegate: AppodealInitializationDelegate {
    func appodealSDKDidInitialize() {
        //here you can do any additional actions
    }
}
