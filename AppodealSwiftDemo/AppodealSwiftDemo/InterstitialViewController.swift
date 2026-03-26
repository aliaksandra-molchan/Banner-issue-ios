//
//  InterstitialViewController.swift
//  AppodealSwiftDemo
//
//  Copyright © 2017 appodeal. All rights reserved.
//

import Appodeal
import UIKit
import StackConsentManager

class InterstitialViewController: RootViewController {
    @IBOutlet weak var placementField: UITextField!
    
    // MARK: Controller Life Cycle
    override func viewDidLoad() {
        super.viewDidLoad()
        Appodeal.setInterstitialDelegate(self)
    }
    
    // MARK: Actions
    @IBAction func showButtonPressed(_ sender: UIButton) {
        Appodeal.showAd(.interstitial,
                        forPlacement: "",
                        rootViewController: self)
    }
}


extension InterstitialViewController: AppodealInterstitialDelegate {
    func interstitialDidLoadAdIsPrecache(_ precache: Bool) {}
    func interstitialDidFailToLoadAd() {}
    func interstitialDidFailToPresent() {}
    func interstitialWillPresent() {}
    func interstitialDidDismiss() {}
    func interstitialDidClick() {}
}
