//
//  MenuManager.swift
//  Fuwari
//
//  Created by Kengo Yokoyama on 2016/12/25.
//  Copyright © 2016年 AppKnop. All rights reserved.
//

import Cocoa
import Magnet
import Sauce

class MenuManager: NSObject {

    static let shared = MenuManager()
    let statusItem = NSStatusBar.system.statusItem(withLength: NSStatusItem.squareLength)
    
    private var captureItem = NSMenuItem()
    private var showhideItem = NSMenuItem()
    private var clickthroughItem = NSMenuItem()

    func configure() {
        if let button = statusItem.button {
            button.image = NSImage(named: "MenuIcon")
        }
        
        captureItem = NSMenuItem(title: LocalizedString.Capture.value, action: #selector(AppDelegate.capture), keyEquivalent: "")
        updateKeyCombo(for: .capture)

        showhideItem = NSMenuItem(title: LocalizedString.Hide.value, action: #selector(AppDelegate.showhide), keyEquivalent: "")
        updateKeyCombo(for: .showhide)
        
        clickthroughItem = NSMenuItem(title: LocalizedString.ClickThrough.value, action: #selector(AppDelegate.toggleClickThrough), keyEquivalent: "")
        updateClickThrough()

        let menu = NSMenu()
        menu.addItem(NSMenuItem(title: LocalizedString.About.value, action: #selector(AppDelegate.openAbout), keyEquivalent: ""))
        menu.addItem(NSMenuItem.separator())
        menu.addItem(NSMenuItem(title: LocalizedString.Preference.value, action: #selector(AppDelegate.openPreferences), keyEquivalent: ","))
        menu.addItem(clickthroughItem)
        menu.addItem(NSMenuItem.separator())
        menu.addItem(captureItem)
        menu.addItem(showhideItem)
        menu.addItem(NSMenuItem.separator())
        menu.addItem(NSMenuItem(title: LocalizedString.QuitFuwari.value, action: #selector(AppDelegate.quit), keyEquivalent: "q"))
        
        statusItem.menu = menu
    }
    
    func updateKeyCombo(for option: HotKeyManager.Option) {
        let menuItem: NSMenuItem
        switch option {
        case .capture: menuItem = captureItem
        case .showhide: menuItem = showhideItem
        }

        let captureKeyCombo = HotKeyManager.shared.keyCombo(for: option)
        menuItem.keyEquivalent = captureKeyCombo?.characters.lowercased() ?? "-"
        menuItem.keyEquivalentModifierMask = NSEvent.ModifierFlags(carbonModifiers: captureKeyCombo?.modifiers ?? 0)
    }

    func updateShowHide(willShow: Bool) {
        showhideItem.title = willShow ? LocalizedString.ShowAll.value : LocalizedString.HideAll.value
    }

    func updateClickThrough() {
        clickthroughItem.state = UserDefaults.standard.bool(forKey: Constants.UserDefaults.clickThrough) ? .on : .off
    }
}
