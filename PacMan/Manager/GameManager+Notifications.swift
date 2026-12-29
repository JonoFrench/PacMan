//
//  GameManager+Notifications.swift
//  PacMan
//
//  Created by Jonathan French on 28.12.26.
//

import Foundation
import GameController

extension GameManager {
    
    func notificationObservers(){
        
        NotificationCenter.default.addObserver(
            self,
            selector: #selector(controllerDidConnect),
            name: .GCControllerDidConnect,
            object: nil
        )

        NotificationCenter.default.addObserver(
            self,
            selector: #selector(controllerDidDisconnect),
            name: .GCControllerDidDisconnect,
            object: nil
        )
    }
}
