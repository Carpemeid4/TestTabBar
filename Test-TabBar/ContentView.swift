//
//  ContentView.swift
//  Test-TabBar
//
//  Created by Dan Andoni on 24.09.2025.
//

import SwiftUI

struct ContentView: View {
    @State private var selectedTab = 0
    
    var body: some View {
        UIKitTabView(selectedIndex: $selectedTab, tabs: [
            TabSpec(title: "Green", imageName: "tab_dashboard") {
                host(
                    ZStack {
                        Color.green
                        
                        Text(" Green ")
                    }
                )
            },
            TabSpec(title: "Orange", imageName: "tab_resources") {
                host(
                    ZStack {
                        Color.orange
                        
                        Text(" Orange ")
                    }
                )
            },
            TabSpec(title: "Chats", imageName: "tab_chats") {
                ChatTabRootController()
            },
            TabSpec(title: "Blue", imageName: "tab_more") {
                host(
                    ZStack {
                        Color.blue
                        
                        Text(" Blue ")
                    }
                )
            }
        ])
    }
}

func host<Content: View>(_ view: Content) -> UIViewController {
    let host = UIHostingController(rootView: view.ignoresSafeArea(.container, edges: .bottom))
    host.view.backgroundColor = .clear
    host.additionalSafeAreaInsets = .zero
    host.view.insetsLayoutMarginsFromSafeArea = false
    
    return host
}

#Preview {
    ContentView()
}
