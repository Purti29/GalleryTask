//
//  CollectionViewCell.swift
//  TaskO2H
//
//  Created by Purti Buha on 14/09/25.
//

import UIKit

class CollectionViewCell: UICollectionViewCell {
    
    //MARK: - Outlers
    @IBOutlet weak var imgView: UIImageView!

    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }
    
//MARK: - Mothods
    func configure(object: GalleryModel) {
        if let url = URL(string: object.image) {
            self.imgView.kf.setImage(with: url, placeholder: UIImage(systemName: "photo"))
        }
    }

}
