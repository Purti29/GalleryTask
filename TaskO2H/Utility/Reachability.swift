//
//  Reachability.swift
//  TaskO2H
//
//  Created by Purti Buha on 15/09/25.
//

import Foundation
import Network

class NetworkMonitor {
    static let shared = NetworkMonitor()
    
     let monitor = NWPathMonitor()
    private let queue = DispatchQueue.global(qos: .background)
    
    private(set) var isConnected: Bool
    
    private init() {
        // Get the initial path
        let initialPath = monitor.currentPath
        self.isConnected = initialPath.status == .satisfied
        
        monitor.pathUpdateHandler = { path in
            self.isConnected = path.status == .satisfied
        }
        monitor.start(queue: queue)
    }
}

