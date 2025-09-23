//
//  UIViewController+Extension.swift
//  TaskO2H
//
//  Created by Purti Buha on 14/09/25.
//

import Foundation
import UIKit

extension UIViewController {
    /// Show confirmation alert (e.g. for logout, delete, exit)
    func showConfirmationAlert( title: String = "Logout", message: String = "Are you sure you want to logout?", confirmTitle: String = "Logout", cancelTitle: String = "Cancel",
        onConfirm: @escaping () -> Void
    ) {
        let alert = UIAlertController(
            title: title,
            message: message,
            preferredStyle: .alert
        )
        
        // Cancel button
        let cancelAction = UIAlertAction(title: cancelTitle, style: .cancel, handler: nil)
        alert.addAction(cancelAction)
        
        // Confirm button
        let confirmAction = UIAlertAction(title: confirmTitle, style: .destructive) { _ in
            onConfirm()
        }
        alert.addAction(confirmAction)
        
        self.present(alert, animated: true, completion: nil)
    }
    
    func showAlert(title: String, message: String, okTitle: String = "OK") {
            let alert = UIAlertController(
                title: title,
                message: message,
                preferredStyle: .alert
            )
            alert.addAction(UIAlertAction(title: okTitle, style: .default, handler: nil))
            self.present(alert, animated: true, completion: nil)
        }
}


class CBAlertController {
    
    class func present(title: String, message: String, from presentingViewController: UIViewController? = nil, okButtonTitle: String? = "Okay", attributedString: String? = nil, okAction: (()->Void)? = nil) {
        let alertController = UIAlertController(title: title, message: message, preferredStyle: .alert)
        // Customize the alert action label
        let alertAction = UIAlertAction(title: okButtonTitle, style: .default, handler: { (alertAction) in okAction?() })
        alertController.addAction(alertAction)
        
        
        
        if presentingViewController == nil {
            APPDELEGATE.window?.rootViewController?.present(alertController, animated: true, completion: nil)
        }
        else {
            (presentingViewController)?.present(alertController, animated: true, completion: nil)
        }
    }
    
    class func present(title: String, message: String, okTitle: String, cancelTitle: String, from presentingViewController: UIViewController? = nil, okAction: @escaping () -> Void) {
        let alertController = UIAlertController(title: title, message: message, preferredStyle: .alert)
        let okAction = UIAlertAction(title: okTitle, style: .default, handler: { _ in okAction() } )
        let cancelAction = UIAlertAction(title: cancelTitle, style: .cancel)
        alertController.addAction(okAction)
        alertController.addAction(cancelAction)
        
        (presentingViewController)?.present(alertController, animated: true, completion: nil)
    }
    
    class func present(title: String, message: String, okTitle: String, cancelTitle: String, from presentingViewController: UIViewController? = nil, okAction: @escaping () -> Void, cancelAction: @escaping () -> Void) {
        let alertController = UIAlertController(title: title, message: message, preferredStyle: .alert)
        let okAction = UIAlertAction(title: okTitle, style: .default, handler: { _ in okAction() } )
        let cancelAction = UIAlertAction(title: cancelTitle, style: .cancel, handler: { _ in cancelAction() })
        
        alertController.addAction(okAction)
        alertController.addAction(cancelAction)
        (presentingViewController)?.present(alertController, animated: true, completion: nil)
    }
    
}
