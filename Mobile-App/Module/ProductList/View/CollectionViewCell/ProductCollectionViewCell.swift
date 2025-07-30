//
//  ProductCollectionViewCell.swift
//  Mobile-App
//
//  Created by Ritik Lingayat on 19/07/25.
//

import UIKit

class ProductCollectionViewCell: UICollectionViewCell {
    @IBOutlet weak var catTitleLbl: UILabel!

    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
//        catTitleLbl.layer.cornerRadius = 10
//        catTitleLbl.clipsToBounds = true
        self.styleCell()
    }
    
    func styleCell() {
        self.layer.borderColor = UIColor.systemBlue.cgColor  // Or systemBlue.cgColor if needed
        self.layer.borderWidth = 1.0
        self.layer.cornerRadius = self.frame.height / 2     // Makes it pill/rounded
        self.clipsToBounds = true
    }

}
