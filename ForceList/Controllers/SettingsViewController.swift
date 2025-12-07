//
//  SettingsViewController.swift
//  ForceList
//
//  Created by Yevheniia Kolkova on 04/12/2025.
//

import UIKit

class SettingsViewController: UIViewController {

    @IBOutlet weak var titleLabel: UILabel!
    @IBOutlet weak var subtitleLabel: UILabel!
    @IBOutlet weak var modalView: UIView!
    @IBOutlet weak var segmentedControl: UISegmentedControl!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupScene()
    }
    
    private func setupScene() {
        titleLabel.font = .style(.h1)
        subtitleLabel.font = .style(.secondaryText)
        
        modalView.transform = CGAffineTransform(scaleX: 0, y: 0)
        
        let window = UIApplication.shared.connectedScenes.flatMap { ($0 as? UIWindowScene)?.windows ?? [] }.first { $0.isKeyWindow }
        
        if let window = window {
            switch window.overrideUserInterfaceStyle {
            case .light:
                segmentedControl.selectedSegmentIndex = 0
            case .dark:
                segmentedControl.selectedSegmentIndex = 1
            case .unspecified:
                segmentedControl.selectedSegmentIndex = 2
            @unknown default:
                segmentedControl.selectedSegmentIndex = 2
            }
        }
    }
    
    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        
        UIView.animate(withDuration: 0.50, delay: 0, usingSpringWithDamping: 0.7, initialSpringVelocity: 3, options: [.curveEaseOut]) {
            self.modalView.transform = CGAffineTransform.identity
        }

    }
    
    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        
        modalView.layer.cornerRadius = 5
    }
    
    @IBAction func segmentChanged(_ sender: UISegmentedControl) {
        
        let window = UIApplication.shared.connectedScenes.flatMap { ($0 as? UIWindowScene)?.windows ?? [] }.first { $0.isKeyWindow }
        
        switch sender.selectedSegmentIndex {
        case 0:
            window?.overrideUserInterfaceStyle = .light
            UserDefaults.standard.set(0, forKey: "ThemeMode")
        case 1:
            window?.overrideUserInterfaceStyle = .dark
            UserDefaults.standard.set(1, forKey: "ThemeMode")
        case 2:
            window?.overrideUserInterfaceStyle = .unspecified
            UserDefaults.standard.set(2, forKey: "ThemeMode")
        default:
            window?.overrideUserInterfaceStyle = .unspecified
            UserDefaults.standard.set(2, forKey: "ThemeMode")
        }
    }
    
  
    @IBAction func closeTapped(_ sender: UIButton) {
        dismiss(animated: true)
    }
    
}
