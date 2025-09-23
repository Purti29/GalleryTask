//
//  APIManager.swift
//  TaskO2H
//
//  Created by Purti Buha on 15/09/25.
//

import Foundation
import UIKit

enum APIResult<T> {
    case success(T)
    case failure(Error)
}



class APIManager {
    
    static let shared = APIManager()

    func fetchUsers(page: Int = 1, limit: Int = 20, completion: @escaping (APIResult<[GalleryModel]>) -> Void) {
        
    
        if !Reachability.isConnectedToNetwork() {
            // 🚫 No Internet → Load only local data
            let localUsers = CoreDataManager.shared.fetchImages()
            if !localUsers.isEmpty {
                let mappedUsers = localUsers.map { GalleryModel(image: $0.image ?? "", id: $0.id) }
                completion(.success(mappedUsers))
            } else {
                completion(.failure(NSError(domain: "", code: -1009, userInfo: [NSLocalizedDescriptionKey: "No Internet and No Local Data Found"])))
                CBAlertController.present(title: "Opps!!", message: "No Internet and No Local Data Found",from: UIWindow.visibleViewController())

            }
            return
        }
        
        //  Internet available → call API
        guard let url = URL(string: "\(baseUrl)\(limit)") else {
            completion(.failure(NSError(domain: "", code: 400, userInfo: [NSLocalizedDescriptionKey: "Invalid URL"])))
            return
        }
        
        URLSession.shared.dataTask(with: url) { data, response, error in
            // Network error
            if let error = error {
                completion(.failure(error))
                return
            }
            
            guard let httpResponse = response as? HTTPURLResponse,
                  (200...299).contains(httpResponse.statusCode),
                  let data = data else {
                completion(.failure(NSError(domain: "", code: 500, userInfo: [NSLocalizedDescriptionKey: "Invalid Response"])))
                return
            }
            
            do {
                let users = try JSONDecoder().decode([GalleryModel].self, from: data)
                
                completion(.success(users))
            } catch {
                completion(.failure(error))
            }
        }.resume()
    }

    
}
