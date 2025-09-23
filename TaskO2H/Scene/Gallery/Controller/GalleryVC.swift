//
//  GalleryVC.swift
//  TaskO2H
//
//  Created by Purti Buha on 14/09/25.
//

import Foundation
import UIKit
import Kingfisher

class GalleryVC: UIViewController {
    
    //MARK: - Outlets
    @IBOutlet weak var collectionView: UICollectionView!
 
    
    //MARK: - Variable
    
    var loader = UIActivityIndicatorView()
    var islastIndex: Bool = false
    let viewModel = GalleryViewModel()

    //MARK: - Factory mothod

    class func viewController() -> GalleryVC {
        return UIStoryboard.init(name: StoryboardName.Gallery, bundle: nil).instantiateViewController(withIdentifier: "GalleryVC") as! GalleryVC
    }

    //MARK: - view life cycle
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        self.navigationController?.isNavigationBarHidden = false
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        self.setupView()
    }
    
    //MARK: - Custom method
    
    func setupView() {
        self.applyStyle()
        self.setupCollectionView()
        self.setupViewModelObserver()
    }
    
    
    private func setupViewModelObserver() {
        self.showLoader()
        viewModel.apiResult = { [weak self] result in
            guard let self = self else { return }
            DispatchQueue.main.async {
                switch result {
                case .success:
                    DispatchQueue.main.async {
                        self.hideLoader()
                        self.reloadCollectionView()
                    }
                case .failure(let error):
                    print("Pagination Error:", error.localizedDescription)
                    DispatchQueue.main.async {
                        self.hideLoader()
                        self.showAlert(title: "Error", message: error.localizedDescription)
                    }
                }
            }
        }
        
        // Load first page
        viewModel.fetchNextPage()
    }
    
    func reloadCollectionView() {
        collectionView.reloadData()
    }
    
    func showLoader() {
        // Initialize loader
        loader = UIActivityIndicatorView(style: .large)
        
        // Position in the center
        loader.center = self.view.center
        loader.hidesWhenStopped = true
        
        // Optional: Background dim
        let backgroundView = UIView(frame: self.view.bounds)
        backgroundView.backgroundColor = UIColor.black.withAlphaComponent(0.3)
        backgroundView.tag = 999 // for easy removal
        self.view.addSubview(backgroundView)
        
        // Add loader
        backgroundView.addSubview(loader)
        loader.startAnimating()
    }

    func hideLoader() {
        // Stop and remove loader
        loader.stopAnimating()
        loader.superview?.removeFromSuperview()
    }
    
    func applyStyle() {
        self.navigationController?.isNavigationBarHidden = false
    }
    
    func setupCollectionView(){
        self.collectionView.register(UINib(nibName: "CollectionViewCell", bundle: nil), forCellWithReuseIdentifier: "CollectionViewCell")
        self.collectionView.delegate = self
        self.collectionView.dataSource = self
    }
    
    func goToImageViewVC(imageObject: GalleryModel) {
        let vc = ImageViewVC.viewController()
        vc.imageObject = imageObject
        self.navigationController?.pushViewController(vc, animated: true)
    }

}


//MARK: - Extension for Collectionview delegate and data source

extension GalleryVC: UICollectionViewDelegate , UICollectionViewDataSource, UICollectionViewDelegateFlowLayout{
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return viewModel.users.count

    }
    
    func collectionView(_ collectionView: UICollectionView,cellForItemAt indexPath: IndexPath) -> UICollectionViewCell
    {
    let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "CollectionViewCell", for: indexPath) as! CollectionViewCell
        
        let image = viewModel.users[indexPath.item]
        cell.configure(object: image)
        
        return cell
    }
    
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        return CGSize(width: collectionView.frame.width / 2 - 10, height: 200)
    }
    
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        let object = viewModel.users[indexPath.item]
        self.goToImageViewVC(imageObject: object)
    }
       
    func scrollViewDidScroll(_ scrollView: UIScrollView) {
          let offsetY = scrollView.contentOffset.y
          let contentHeight = scrollView.contentSize.height
          let frameHeight = scrollView.frame.size.height
          
          if offsetY > contentHeight - frameHeight * 2 {
              viewModel.fetchNextPage()
          }
      }

}


//MARK: - extension for @IBACtion
extension GalleryVC {
    
    @IBAction func btnProfileTapped(_ sender: UIButton) {
        let vc = ProfileVC.viewController()
        self.navigationController?.pushViewController(vc, animated: true)
    }
}


