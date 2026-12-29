//
//  GameManager+Controller.swift
//  PacMan
//
//  Created by Jonathan French on 28.12.26.
//

import Foundation
import GameController

extension GameManager {
    
    func setupController(_ controller: GCController) {
        if let gamepad = controller.extendedGamepad {
            // Respond to button presses and axis movements
            gamepad.buttonA.pressedChangedHandler = { [self] (button, value, pressed) in
                if pressed {
                    print("button a pressed")
                    DispatchQueue.main.async { [self] in
                        if gameState == .intro {
                            padPlay = true
                            play()
                        }
                    }
                }
                
                gamepad.dpad.valueChangedHandler = {[unowned self] _, xValue, yValue in
                    DispatchQueue.main.async { [self] in
//                        print("Left dpad moved: x = \(xValue), y = \(yValue)")
                        if xValue == -0.0 && yValue == 0.0 {
                            if gameState == .playing {
                                self.requestedDirection = .stop
                            }
                        } else
                        if xValue < 0.0 {
                            if gameState == .playing {
                                self.requestedDirection = .left
                            }
                        } else
                        if xValue > 0.0 {
                            if gameState == .playing {
                                self.requestedDirection = .right
                            }
                        } else
                        if yValue < 0.0 {
                            if gameState == .playing {
                                self.requestedDirection = .down
                            }
                        } else
                        if yValue > 0.0 {
                            if gameState == .playing {
                                self.requestedDirection = .up
                            }
                        }
                    }
                }
                
                gamepad.leftThumbstick.valueChangedHandler = { [self] (dpad, xValue, yValue) in
//                    print("Left thumbstick moved: x = \(xValue), y = \(yValue)")
                    if xValue == -0.0 && yValue == 0.0 {
                        if gameState == .playing {
                            self.requestedDirection = .stop
                        }
                    } else
                    if xValue == -1.0 {
                        if gameState == .playing {
                            self.requestedDirection = .left
                        }
                    } else
                    if xValue == 1.0 {
                        if gameState == .playing {
                            self.requestedDirection = .right
                        }
                    } else
                    if yValue == -1.0 {
                        if gameState == .playing {
                            self.requestedDirection = .down
                        }
                    } else
                    if yValue == 1.0 {
                        if gameState == .playing {
                            self.requestedDirection = .up
                        }
                    }
                }
            }
        }
    }
    
    @objc func controllerDidConnect(notification: Notification) {
        if let controller = notification.object as? GCController {
            // Set up your controller
            setupController(controller)
        }
    }

    @objc func controllerDidDisconnect(notification: Notification) {
        // Handle controller disconnection if needed
    }
}
