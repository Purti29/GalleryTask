//
//  String+Extension.swift
//  TaskO2H
//
//  Created by Purti Buha on 14/09/25.
//

import Foundation
import UIKit

extension String {
    /// Apply different fonts to specific substrings
    /// - Parameter fonts: Array of (substring, font)
    /// - Returns: NSAttributedString with applied fonts
    func attributed(with fonts: [(String, UIFont)]) -> NSAttributedString {
        let attributedString = NSMutableAttributedString(string: self)
        
        for (substring, font) in fonts {
            if let range = self.range(of: substring) {
                let nsRange = NSRange(range, in: self)
                attributedString.addAttribute(.font, value: font, range: nsRange)
            }
        }
        return attributedString
    }
}
