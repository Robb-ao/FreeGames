//
//  ViewController.swift
//  FreeGames
//
//  Created by Mananas on 23/11/2026.
//

import UIKit

class ViewController: UIViewController {
    
    var gameList: [Game] = []

    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
        
        Task {
            gameList = await FreeToGameApi.getGamesList()
            
            DispatchQueue.main.async {
                print(self.gameList)
            }
        }
    }


}

