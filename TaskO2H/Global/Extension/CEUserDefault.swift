//
//  CEUserDefualt.swift
//  TaskO2H
//
//  Created by Purti Buha on 14/09/25.
//

import Foundation
//
//  CEUserDefault.swift
//
//
//  Created by MacMini on 21/11/2019.


import Foundation

enum CEUserDefault {
    
    case loginUserData
    
    var key: String {
        switch self {
        case .loginUserData: return "loginUserData"
        }
    }
    
    // Replace with your App Group ID
    private var userDefaults: UserDefaults? {
        return UserDefaults()
    }
    
    
    var value: Any? {
        return userDefaults?.object(forKey: key)
    }
    
    func setValue(_ valueToSet: Any) {
        userDefaults?.set(valueToSet, forKey: key)
        userDefaults?.synchronize()
    }
    
    func remove() {
        userDefaults?.removeObject(forKey: key)
        userDefaults?.synchronize()
    }
    
}
