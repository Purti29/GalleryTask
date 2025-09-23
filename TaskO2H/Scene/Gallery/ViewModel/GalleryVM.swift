//
//  GalleryVM.swift
//  TaskO2H
//
//  Created by Purti Buha on 14/09/25.
//

import Foundation

class GalleryViewModel {
    
    //MARK:- Class Variable

    var users: [GalleryModel] = []
    var apiResult: ((APIResult<[GalleryModel]>) -> Void)?
    
    private var currentPage = 1
    private var isFetching = false
    private let limit = 20
    
    //    //MARK:- Init
    //    init() {
    //    }
    
    // MARK:-  Web Services

    func fetchNextPage() {
        guard !isFetching else { return }
        isFetching = true
        
        APIManager.shared.fetchUsers(page: currentPage, limit: limit) { [weak self] result in
            
            guard let self = self else { return }
            
            self.isFetching = false
            switch result {
            case .success(let newUsers):
                
                self.users.append(contentsOf: newUsers)
                self.saveNewObjectINCoreData()
                self.apiResult?(.success(newUsers))
                self.currentPage += 1
                
            case .failure(let error):
                self.apiResult?(.failure(error))
            }
        }
    }
    
    // Save data in local coredata
    func saveNewObjectINCoreData() {
        DispatchQueue.global(qos: .background).async {
            let context = CoreDataManager.shared.container.newBackgroundContext()
            context.perform {
                for user in self.users {
                    CoreDataManager.shared.saveImageItem(user, context: context)
                }
                do {
                    try context.save()
                } catch {
                    print("❌ CoreData save error: \(error)")
                }
            }
        }
    }
    
    
}
