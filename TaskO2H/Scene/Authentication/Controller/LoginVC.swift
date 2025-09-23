//
//  ViewController.swift
//  TaskO2H
//
//  Created by Purti Buha on 13/09/25.
//

import UIKit
import GoogleSignIn

class LoginVC: UIViewController {
    
    //MARK: - Outlest
    
    @IBOutlet weak var btnGoogle: GIDSignInButton!
    
    
    //MARK: - Factory mothod
    
    class func viewController() -> LoginVC {
        return UIStoryboard.init(name: StoryboardName.Main, bundle: nil).instantiateViewController(withIdentifier: "LoginVC") as! LoginVC
    }
    
   //MARK: - View Life cycle
    
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
        self.setupView()
    }
    
    //MARK: - Custom method
    
    func setupView() {
        self.btnGoogle.style = .iconOnly
        self.btnGoogle.layer.cornerRadius = 15
    }
    
    func setupGoogleSignIn() {
        let config = GIDConfiguration(clientID: googleClientID)
        GIDSignIn.sharedInstance.configuration = config
        GIDSignIn.sharedInstance.signIn(withPresenting: self) { signInResult, error in
            if let error = error {
                // Show alert if sign-in failed
                self.showAlert(title: "Login Failed", message: error.localizedDescription)
                return
            }
            
            //  If sign in succeeded
            guard let signInResult = signInResult else { return }
            let user = signInResult.user
            
            let userData: [String: Any] = [
                "id": user.userID ?? "",
                "name": user.profile?.name ?? "",
                "email": user.profile?.email ?? "",
                "givenName": user.profile?.givenName ?? "",
                "familyName": user.profile?.familyName ?? "",
                "profilePic": user.profile?.imageURL(withDimension: 200)?.absoluteString ?? ""
            ]
            
            let result = userData.mapValues { $0 is NSNull ? "" : $0 }
            CEUserDefault.loginUserData.setValue(result)
            // Redirect to main screen
            APPDELEGATE.setInitialViewController()
        }

    }
    
    func goToGalleryVC() {
        let vc = GalleryVC.viewController()
        self.navigationController?.pushViewController(vc, animated: true)
    }
    
}

//MARK: - Extension for @IBACtion
extension LoginVC {
        
    @IBAction func btnGoogleTapped(_ sender: Any) {
        self.setupGoogleSignIn()
    }
    
    
}
