//
//  ProfileViewController.swift
//  TaskO2H
//
//  Created by Purti Buha on 14/09/25.
//

import Foundation
import UIKit
import GoogleSignIn

class ProfileVC: UIViewController  {
    
    //MARK: - Variable
    @IBOutlet weak var btnLogout: UIButton!
    @IBOutlet weak var lblFullName: UILabel!
    @IBOutlet weak var lblEmail: UILabel!
    @IBOutlet weak var lblID: UILabel!
    
    //MARK: - Factory mothod

    class func viewController() -> ProfileVC {
        return UIStoryboard.init(name: StoryboardName.Main, bundle: nil).instantiateViewController(withIdentifier: "ProfileVC") as! ProfileVC
    }
    
    //MARK: - View Life cycle

    override func viewDidLoad() {
        super.viewDidLoad()
        self.setupView()
    }
    
    //MARK: - Custom method
    func setupView() {
        self.applyStyle()
        if let user = CEUserDefault.loginUserData.value as? [String: Any]{
            
            self.lblEmail.attributedText =
            "Email : \(user["email"] as? String ?? "")" .attributed(with: [
                    ("Email", UIFont.systemFont(ofSize: 18, weight: .bold)),
                    (user["email"] as? String ?? "", UIFont.systemFont(ofSize: 16, weight: .medium))])
            
            self.lblFullName.attributedText =
            "Full Name : \(user["name"] as? String ?? "")"
                .attributed(with: [
                    ("Full Name :", UIFont.systemFont(ofSize: 18, weight: .bold)),
                    (user["name"] as? String ?? "", UIFont.systemFont(ofSize: 16, weight: .medium))
                ])
            self.lblID.attributedText = "ID : \(user["id"] as? String ?? "")"
                .attributed(with: [
                    ("ID :", UIFont.systemFont(ofSize: 18, weight: .bold)),
                    (user["id"] as? String ?? "", UIFont.systemFont(ofSize: 16, weight: .medium))
                ])
        }
    }
    
    func applyStyle() {
        self.btnLogout.layer.cornerRadius = 10
        self.btnLogout.clipsToBounds = true
    }
    
}


//MARK: - extension for @IBAction
extension ProfileVC {
    
    @IBAction func btnLogoutTapped(_ sender: Any) {
        self.showConfirmationAlert( title: "Logout", message: "Are you sure you want to logout?", confirmTitle: "Logout"
          ) {
            GIDSignIn.sharedInstance.signOut()
            CEUserDefault.loginUserData.remove()
            APPDELEGATE.setInitialViewController()
        }
    }
    
    @IBAction func btnBackTapped(_ sender: UIButton) {
        self.navigationController?.popViewController(animated: true)
    }
    
}
