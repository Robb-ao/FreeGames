//
//  DetailViewController.swift
//  FreeGames
//
//  Created by Mananas on 26/11/2026.
//

import UIKit

class DetailViewController: UIViewController, UICollectionViewDataSource {
    
    var game: Game!
    
    @IBOutlet weak var thumbnailImageView: UIImageView!
    
    @IBOutlet weak var titleLabel: UILabel!
    @IBOutlet weak var developerLabel: UILabel!
    @IBOutlet weak var publisherLabel: UILabel!
    @IBOutlet weak var descriptionLabel: UILabel!
    
    
    @IBOutlet weak var screenshotsCollectionView: UICollectionView!
    
    @IBOutlet weak var systemRequirementsOSLabel: UILabel!
    @IBOutlet weak var systemRequirementsProcessorLabel: UILabel!
    @IBOutlet weak var systemRequirementsMemoryLabel: UILabel!
    @IBOutlet weak var systemRequirementsGraphicsLabel: UILabel!
    @IBOutlet weak var systemRequirementsStorageLabel: UILabel!

    @IBOutlet var cardView: [UIView]!
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        screenshotsCollectionView.dataSource = self

        // Do any additional setup after loading the view.
        
        for card in cardView {
            card.roundCorners(radius: 16)
        }
        
        self.navigationItem.title = game.title
        
        Task {
            //Llamada en un hilo secundario o tarea
            game = await FreeToGameApi.getGameById(id: game.id)
            
            DispatchQueue.main.async {
                self.loadData()
            }
        }
    }
    
    func loadData() {
        developerLabel.text = game.developer
        publisherLabel.text = game.publisher
        titleLabel.text = game.title
        thumbnailImageView.loadFrom(url: game.thumbnail)
        descriptionLabel.text = game.description
        
        screenshotsCollectionView.reloadData()
        
        systemRequirementsOSLabel.text = game.systemRequirements?.os
        systemRequirementsProcessorLabel.text = game.systemRequirements?.processor
        systemRequirementsMemoryLabel.text = game.systemRequirements?.memory
        systemRequirementsGraphicsLabel.text = game.systemRequirements?.graphics
        systemRequirementsStorageLabel.text = game.systemRequirements?.storage
    }
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return game.screenshots?.count ?? 0
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "Screenshot Cell", for: indexPath) as! ScreenshotViewCell
        let screenshot = game.screenshots![indexPath.row]
        cell.configure(with: screenshot)
        return cell
        
    }

    @IBAction func showMoreClicked(_ sender: UIButton) {
        if descriptionLabel.numberOfLines == 0 {
            descriptionLabel.numberOfLines = 5
            sender.setTitle("Show more", for: .normal)
            UIView.animate(withDuration: 0.5) {
                sender.imageView?.transform = .identity
            }
        } else {
            descriptionLabel.numberOfLines = 0
            sender.setTitle("Show less", for: .normal)
            sender.setImage(UIImage(systemName: "chevron.up"), for: .normal)
            UIView.animate(withDuration: 0.5) {
                sender.imageView?.transform = CGAffineTransform(scaleX: 1, y: -1)
            }
        }
    }
    
    @IBAction func playButtonClicked(_ sender: Any) {
        if let url = URL(string: game.gameUrl) {
            UIApplication.shared.open(url, options: [:]) { success in
                if !success {
                    // Opcional: Manejar el caso en el que no se pudo abrir la URL
                    print("No se pudo abrir la URL: \(url)")
                }
            }
        }
    }

    
    @IBAction func shareButtonClicked(_ sender: Any) {
        let text = "Look at this game: \(game.profileUrl)"
        
        let textToShare = [text]
        
        let activityController = UIActivityViewController(activityItems: textToShare, applicationActivities: nil)
        activityController.popoverPresentationController?.sourceView = self.view
        
        self.present(activityController, animated: true, completion: nil)
    }
    
}
