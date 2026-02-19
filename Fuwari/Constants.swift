//
//  Constants.swift
//  Fuwari
//
//  Created by Kengo Yokoyama on 2016/12/09.
//  Copyright © 2016年 AppKnop. All rights reserved.
//

import Cocoa

struct Constants {
    struct Notification {
        static let capture     = "capture"
        static let mouseMoved  = "mouseMoved"
        static let showhide    = "showhide"
        static let clickThrough = "clickThrough"
    }
    
    struct UserDefaults {
        static let suppressAlertForLoginItem = "suppressAlertForLoginItem"
        static let uploadConfirmationItem    = "uploadConfirmationItem"
        static let clickThrough              = "clickThroughMode"
        static let closeConfirmation         = "closeConfirmation"
        static let keepAspect                = "keepAspect"
        static let captureKeyCombo           = "captureKeyCombo"
        static let showhideKeyCombo          = "showhideKeyCombo"
        static let movingOpacity             = "movingOpacity"
        static let singleTapCaptureMode      = "singleTapCaptureMode"
        static let doubleTapCaptureMode      = "doubleTapCaptureMode"
    }
    
    struct ImageName {
        static let generalOff = "General"
        static let generalOn  = "GeneralOn"
        static let shortcutOff = "Shortcut"
        static let shortcutOn  = "ShortcutOn"
    }
}
