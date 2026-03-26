import UIKit
import Appodeal

// MARK: - View Controller

final class BannerLayoutDebugViewController: UIViewController {

    // MARK: Views

    private let mapBackgroundView: UIView = {
        let v = UIView()
        v.backgroundColor = UIColor(red: 0.13, green: 0.16, blue: 0.20, alpha: 1)
        v.translatesAutoresizingMaskIntoConstraints = false
        return v
    }()

    private let stationListButton: UIButton = {
        let b = UIButton(type: .system)
        b.setTitle("LIST", for: .normal)
        b.setTitleColor(.black, for: .normal)
        b.titleLabel?.font = UIFont.systemFont(ofSize: 14, weight: .semibold)
        b.backgroundColor = .white
        b.layer.cornerRadius = 8
        b.contentEdgeInsets = UIEdgeInsets(top: 8, left: 14, bottom: 8, right: 14)
        b.translatesAutoresizingMaskIntoConstraints = false
        return b
    }()

    private let filtersButton: UIButton = {
        let b = UIButton(type: .system)
        b.setTitle("FILTERS", for: .normal)
        b.setTitleColor(.black, for: .normal)
        b.titleLabel?.font = UIFont.systemFont(ofSize: 14, weight: .semibold)
        b.backgroundColor = .white
        b.layer.cornerRadius = 8
        b.contentEdgeInsets = UIEdgeInsets(top: 8, left: 14, bottom: 8, right: 14)
        b.translatesAutoresizingMaskIntoConstraints = false
        return b
    }()

    private let showAdButton: UIButton = {
        let b = UIButton(type: .system)
        b.setTitle("SHOW AD", for: .normal)
        b.setTitleColor(.white, for: .normal)
        b.titleLabel?.font = UIFont.systemFont(ofSize: 16, weight: .bold)
        b.backgroundColor = UIColor.systemBlue
        b.layer.cornerRadius = 12
        b.contentEdgeInsets = UIEdgeInsets(top: 12, left: 24, bottom: 12, right: 24)
        b.translatesAutoresizingMaskIntoConstraints = false
        return b
    }()

    private let togglePanel: UIView = {
        let v = UIView()
        v.backgroundColor = UIColor.black.withAlphaComponent(0.6)
        v.layer.cornerRadius = 10
        v.translatesAutoresizingMaskIntoConstraints = false
        return v
    }()

    private let bugLabel: UILabel = {
        let l = UILabel()
        l.text = "BUG"
        l.font = UIFont.monospacedSystemFont(ofSize: 13, weight: .bold)
        l.textColor = UIColor.systemOrange
        l.translatesAutoresizingMaskIntoConstraints = false
        return l
    }()

    private let fixLabel: UILabel = {
        let l = UILabel()
        l.text = "FIX"
        l.font = UIFont.monospacedSystemFont(ofSize: 13, weight: .bold)
        l.textColor = UIColor.systemGreen
        l.translatesAutoresizingMaskIntoConstraints = false
        return l
    }()

    private let fixToggle: UISwitch = {
        let s = UISwitch()
        s.isOn = false
        s.onTintColor = UIColor.systemGreen
        s.translatesAutoresizingMaskIntoConstraints = false
        return s
    }()

    private let adContainerView: UIView = {
        let v = UIView()
        v.backgroundColor = .gray
        v.isHidden = true
        v.translatesAutoresizingMaskIntoConstraints = false
        return v
    }()

    private var adView: APDBannerView!

    // MARK: Constraints

    private var adHeightConstraint: NSLayoutConstraint!
    private var bugConstraints: [NSLayoutConstraint] = []
    private var fixConstraints: [NSLayoutConstraint] = []

    // MARK: Lifecycle

    override func viewDidLoad() {
        super.viewDidLoad()
        setupAdView()
        buildHierarchy()
        applyConstraints()
        applyBugConstraints()
    }

    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        printDebugFrames(phase: "viewDidAppear")
    }

    // MARK: Appodeal Setup

    private func setupAdView() {
        adView = APDBannerView(size: kAPDAdSize320x50)
        adView.rootViewController = self
        adView.usesSmartSizing = true
        adView.delegate = self
        adView.backgroundColor = UIColor.red.withAlphaComponent(0.35)
        adView.translatesAutoresizingMaskIntoConstraints = false
    }

    // MARK: Actions

    @objc private func showAdTapped() {
        showAdButton.isEnabled = false
        showAdButton.setTitle("Loading...", for: .normal)
        adContainerView.isHidden = false
        adView.loadAd()
    }

    @objc private func fixToggleChanged(_ sender: UISwitch) {
        applyBugConstraints()
        showAdButton.isEnabled = false
        showAdButton.setTitle("Loading...", for: .normal)
        adView.loadAd()
        printDebugFrames(phase: sender.isOn ? "toggle → FIX (loading...)" : "toggle → BUG")
    }

    // MARK: Constraint Switching

    private func applyBugConstraints() {
        NSLayoutConstraint.deactivate(fixConstraints)
        NSLayoutConstraint.activate(bugConstraints)
        view.layoutIfNeeded()
    }

    private func applyFixConstraints() {
        NSLayoutConstraint.deactivate(bugConstraints)
        NSLayoutConstraint.activate(fixConstraints)
        view.layoutIfNeeded()
    }

    // MARK: Hierarchy

    private func buildHierarchy() {
        view.addSubview(mapBackgroundView)
        view.addSubview(adContainerView)
        view.addSubview(stationListButton)
        view.addSubview(filtersButton)
        view.addSubview(showAdButton)
        view.addSubview(togglePanel)
        togglePanel.addSubview(bugLabel)
        togglePanel.addSubview(fixToggle)
        togglePanel.addSubview(fixLabel)

        showAdButton.addTarget(self, action: #selector(showAdTapped), for: .touchUpInside)
        fixToggle.addTarget(self, action: #selector(fixToggleChanged(_:)), for: .valueChanged)

        adContainerView.subviews.forEach { $0.removeFromSuperview() }
        adView.removeFromSuperview()
        adContainerView.addSubview(adView)
    }

    // MARK: Constraints

    private func applyConstraints() {
        NSLayoutConstraint.activate([
            mapBackgroundView.topAnchor.constraint(equalTo: view.topAnchor),
            mapBackgroundView.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            mapBackgroundView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            mapBackgroundView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
        ])

        NSLayoutConstraint.activate([
            showAdButton.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            showAdButton.centerYAnchor.constraint(equalTo: view.centerYAnchor),
        ])

        NSLayoutConstraint.activate([
            togglePanel.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 12),
            togglePanel.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -16),
            bugLabel.leadingAnchor.constraint(equalTo: togglePanel.leadingAnchor, constant: 10),
            bugLabel.centerYAnchor.constraint(equalTo: togglePanel.centerYAnchor),
            fixToggle.leadingAnchor.constraint(equalTo: bugLabel.trailingAnchor, constant: 6),
            fixToggle.centerYAnchor.constraint(equalTo: togglePanel.centerYAnchor),
            fixToggle.topAnchor.constraint(equalTo: togglePanel.topAnchor, constant: 8),
            fixToggle.bottomAnchor.constraint(equalTo: togglePanel.bottomAnchor, constant: -8),
            fixLabel.leadingAnchor.constraint(equalTo: fixToggle.trailingAnchor, constant: 6),
            fixLabel.centerYAnchor.constraint(equalTo: togglePanel.centerYAnchor),
            fixLabel.trailingAnchor.constraint(equalTo: togglePanel.trailingAnchor, constant: -10),
        ])

        NSLayoutConstraint.activate([
            stationListButton.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            stationListButton.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor, constant: -75),
        ])

        NSLayoutConstraint.activate([
            filtersButton.leadingAnchor.constraint(equalTo: stationListButton.trailingAnchor, constant: 10),
            filtersButton.centerYAnchor.constraint(equalTo: stationListButton.centerYAnchor),
        ])

        adHeightConstraint = adContainerView.heightAnchor.constraint(equalToConstant: 0)
        adHeightConstraint.priority = .defaultHigh
        NSLayoutConstraint.activate([
            adContainerView.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            adContainerView.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            adContainerView.topAnchor.constraint(equalTo: stationListButton.bottomAnchor, constant: 5),
            adContainerView.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor, constant: -15),
            adHeightConstraint,
        ])

        bugConstraints = [
            adView.topAnchor.constraint(equalTo: adContainerView.topAnchor),
            adView.bottomAnchor.constraint(equalTo: adContainerView.bottomAnchor),
            adView.leftAnchor.constraint(equalTo: adContainerView.leftAnchor),
            adView.rightAnchor.constraint(equalTo: adContainerView.rightAnchor),
        ]
    }

    // MARK: Debug Output

    private func printDebugFrames(phase: String) {
        let mode = fixToggle.isOn ? "FIX" : "BUG"
        print("\n──────────────────────────────────────────")
        print("DEBUG [\(phase)] mode=\(mode)")
        print("adContainerView.frame : \(adContainerView.frame)")
        print("adView.frame          : \(adView.frame)")
        print("adHeightConstraint    : \(adHeightConstraint.constant)")
        print("──────────────────────────────────────────\n")
    }
}

// MARK: - AppodealBannerViewDelegate

extension BannerLayoutDebugViewController: AppodealBannerViewDelegate {

    func bannerViewDidLoadAd(_ bannerView: APDBannerView, isPrecache precache: Bool) {
        adHeightConstraint.constant = bannerView.frame.height

        if fixToggle.isOn {
            let containerWidth = adContainerView.bounds.width
            let adWidth = bannerView.adSize.width > 0 ? bannerView.adSize.width : bannerView.frame.width
            let adHeight = bannerView.adSize.height > 0 ? bannerView.adSize.height : bannerView.frame.height
            let isSmartBanner = adWidth >= containerWidth - 10
            if isSmartBanner {
                fixConstraints = bugConstraints
                print("[FIX] smart banner (\(adWidth)pt) — filling container")
            } else {
                fixConstraints = [
                    adView.widthAnchor.constraint(equalToConstant: adWidth),
                    adView.heightAnchor.constraint(equalToConstant: adHeight),
                    adView.centerXAnchor.constraint(equalTo: adContainerView.centerXAnchor),
                    adView.centerYAnchor.constraint(equalTo: adContainerView.centerYAnchor),
                ]
                print("[FIX] regular banner (\(adWidth)pt) — centering in container (\(containerWidth)pt)")
            }
            applyFixConstraints()
        }

        view.layoutIfNeeded()
        showAdButton.isEnabled = true
        showAdButton.setTitle("RELOAD AD", for: .normal)
        printDebugFrames(phase: "bannerViewDidLoadAd (isPrecache: \(precache))")
    }

    func bannerView(_ bannerView: APDBannerView, didFailToLoadAdWithError error: Error) {
        showAdButton.isEnabled = true
        showAdButton.setTitle("SHOW AD", for: .normal)
        print("\n[BannerLayoutDebug] Failed to load ad: \(error.localizedDescription)\n")
    }

    func bannerViewDidInteract(_ bannerView: APDBannerView) {}
    func bannerViewDidShow(_ bannerView: APDBannerView) {}
}
