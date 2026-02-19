//
//  HotKeyManager.swift
//  Fuwari
//
//  Created by Kengo Yokoyama on 2016/12/18.
//  Copyright © 2016年 AppKnop. All rights reserved.
//

import Foundation
import Magnet
import Carbon

final class HotKeyManager: NSObject {
    
    static let shared = HotKeyManager()
    private let defaults = UserDefaults.standard
    
    enum Option {
        case capture
        case showhide

        var id: String {
            switch self {
            case .capture: return "capture"
            case .showhide: return "showhide"
            }
        }

        var defaultsKey: String {
            switch self {
            case .capture: return Constants.UserDefaults.captureKeyCombo
            case .showhide: return Constants.UserDefaults.showhideKeyCombo
            }
        }

        var action: Selector {
            switch self {
            case .capture: return #selector(AppDelegate.capture)
            case .showhide: return #selector(AppDelegate.showhide)
            }
        }

        var defaultCombo: KeyCombo? {
            switch self {
            case .capture: return KeyCombo(key: .seven, cocoaModifiers: [.command, .shift])
            case .showhide: return nil
            }
        }
    }

    func keyCombo(for option: Option) -> KeyCombo? {
        return self.defaults.archiveDataForKey(KeyCombo.self, key: option.defaultsKey) ?? option.defaultCombo
    }

    func set(keyCombo: KeyCombo?, for option: Option) {
        if let keyCombo = keyCombo {
            defaults.setArchiveData(keyCombo, forKey: option.defaultsKey)
        } else {
            defaults.removeObject(forKey: option.defaultsKey)
        }

        registerHotKey(keyCombo, for: option)
    }

    func configure() {
        registerHotKey(keyCombo(for: .capture), for: .capture)
        registerHotKey(keyCombo(for: .showhide), for: .showhide)
    }
}

extension HotKeyManager {
    func registerHotKey(_ keyCombo: KeyCombo?, for option: Option) {
        HotKeyCenter.shared.unregisterHotKey(with: option.id)

        if let keyCombo = keyCombo {
            let hotKey = HotKey(identifier: option.id, keyCombo: keyCombo, target: AppDelegate(), action: option.action)
            hotKey.register()
        }

        MenuManager.shared.updateKeyCombo(for: option)
    }
}
