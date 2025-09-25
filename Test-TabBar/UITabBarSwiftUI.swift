//
//  UITabBarSwiftUI.swift
//  Test-TabBar
//
//  Created by Dan Andoni on 24.09.2025.
//

import UIKit
import SwiftUI

let unselected = UIColor.gray
let selected   = UIColor.black
let bg         = UIColor.orange

private var tabBarAppearance: UITabBarAppearance {
    func style(_ a: UITabBarItemAppearance) {
        a.normal.iconColor = unselected
        a.normal.titleTextAttributes   = [.foregroundColor: unselected]
        a.selected.iconColor = selected
        a.selected.titleTextAttributes = [.foregroundColor: selected]
        a.normal.titlePositionAdjustment = .zero
        a.selected.titlePositionAdjustment = .zero
    }
    
    let ap = UITabBarAppearance()
    ap.configureWithOpaqueBackground()
    ap.backgroundColor = bg
    ap.shadowColor = UIColor(white: 0.85, alpha: 1)
    
    style(ap.stackedLayoutAppearance)
    style(ap.inlineLayoutAppearance)
    style(ap.compactInlineLayoutAppearance)
    return ap
}

final class MyTabBarController: UITabBarController {
    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        // Re-assert our appearance in case a child changed it.
        tabBar.standardAppearance = tabBarAppearance
        tabBar.scrollEdgeAppearance = tabBarAppearance
        tabBar.tintColor = UIColor.orange
        tabBar.unselectedItemTintColor = unselected
    }
}

struct TabSpec {
    let title: String
    let imageName: String
    let makeRoot: () -> UIViewController
}

struct UIKitTabView: UIViewControllerRepresentable {
    @Binding var selectedIndex: Int
    let tabs: [TabSpec]
    
    func makeUIViewController(context: Context) -> UITabBarController {
        let tbc = MyTabBarController()
        tbc.delegate = context.coordinator
        
        // >>> Appearance (fixes white safe-area + hairline + unselected color)
        let unselected = unselected    // tweak to taste
        let selected = selected // if you have a brand color, use it
        
        tbc.tabBar.standardAppearance = tabBarAppearance
        if #available(iOS 15.0, *) {
            tbc.tabBar.scrollEdgeAppearance = tabBarAppearance // fixes white “underlay” at the bottom
        }
        tbc.tabBar.tintColor = selected
        tbc.tabBar.unselectedItemTintColor = unselected
        tbc.tabBar.isTranslucent = true
        // <<< Appearance
        
        // Build children (YOU choose which ones are wrapped in a UINavigationController)
        tbc.viewControllers = tabs.map { spec in
            let vc = spec.makeRoot()
            vc.tabBarItem = UITabBarItem(
                title: spec.title,
                image: UIImage(named: spec.imageName)?.withRenderingMode(.alwaysTemplate),      // ensure tint works
                selectedImage: UIImage(named: spec.imageName)?.withRenderingMode(.alwaysTemplate)
            )
            if vc.title?.isEmpty ?? true { vc.title = spec.title }
            return vc
        }
        
        tbc.selectedIndex = selectedIndex
        return tbc
    }
    
    func updateUIViewController(_ tbc: UITabBarController, context: Context) {
        if tbc.selectedIndex != selectedIndex { tbc.selectedIndex = selectedIndex }
    }
    
    func makeCoordinator() -> Coordinator { Coordinator(selectedIndex: $selectedIndex) }
    
    final class Coordinator: NSObject, UITabBarControllerDelegate {
        @Binding var selectedIndex: Int
        init(selectedIndex: Binding<Int>) { _selectedIndex = selectedIndex }
        func tabBarController(_ tabBarController: UITabBarController, didSelect viewController: UIViewController) {
            if let idx = tabBarController.viewControllers?.firstIndex(of: viewController) {
                selectedIndex = idx
            }
        }
    }
}
