//
//  ChatContainerView.swift
//  Test-TabBar
//
//  Created by Dan Andoni on 24.09.2025.
//

import UIKit
import CometChatUIKitSwift

final class ChatTabRootController: UINavigationController {
    init() {
        super.init(rootViewController: CometChatConversations())
        navigationBar.prefersLargeTitles = true
        tabBarItem = UITabBarItem(
            title: "Chats",
            image: UIImage(named: "tab_chat")?.withRenderingMode(.alwaysTemplate),
            selectedImage: UIImage(named: "tab_chat")?.withRenderingMode(.alwaysTemplate)
        )
        title = "Chats"
        tabBarItem.title = "Chats"
    }
    @available(*, unavailable) required init?(coder: NSCoder) { fatalError() }
}
