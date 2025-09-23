//
//  ImageViewVC.swift
//  TaskO2H
//
//  Created by Purti Buha on 14/09/25.
//

import Foundation
import UIKit

class ImageViewVC : UIViewController {
    
    //MARK: - Outlets
    
    @IBOutlet weak var imgview: UIImageView!
    
    //MARK: - Variable
    
    var imageObject : GalleryModel?
    
    //MARK: - Factory Method
    class func viewController() -> ImageViewVC {
        return UIStoryboard.init(name: StoryboardName.Gallery, bundle: nil).instantiateViewController(withIdentifier: "ImageViewVC") as! ImageViewVC
    }

    //MARK: - View Life cycle
    override func viewDidLoad() {
        super.viewDidLoad()
        self.setupView()
    }

    func setupView() {
        if let url = URL(string: self.imageObject?.image ?? "") {
            self.imgview.kf.setImage(with: url)
        }
    }
    
}

//MARK: -  Extension for @IBACtion
extension ImageViewVC {
    
    @IBAction func backBtnTapped(_ sender: Any) {
        self.navigationController?.popViewController(animated: true)
    }
}
