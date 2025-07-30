//
//  DetailCollectionViewCell.swift
//  Mobile-App
//
//  Created by Ritik Lingayat on 19/07/25.
//

import UIKit

class DetailCollectionViewCell: UICollectionViewCell {
    @IBOutlet weak var imgView: UIImageView!

    override func awakeFromNib() {
        super.awakeFromNib()
    }
    
    func configure(ImageName:String) {
        imgView.image = UIImage(named: ImageName)
    }
}
