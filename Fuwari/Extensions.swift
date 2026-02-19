//
//  Extensions.swift
//  Fuwari
//
//  Created by Denis Stanishevskiy on 19.02.2026.
//

import Cocoa

extension NSRect {
    func fitTo(atMost limit: CGFloat) -> NSRect {
        guard self.width > 0 && self.height > 0 else { return self }
        let largest = max(self.width, self.height)
        guard largest > limit else { return self }

        let ratio = limit / largest
        return NSRect(origin: self.origin, size: CGSize(width: self.width * ratio, height: self.height * ratio))
    }
}
