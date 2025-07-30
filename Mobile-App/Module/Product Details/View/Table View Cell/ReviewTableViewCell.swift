//
//  ReviewTableViewCell.swift
//  Mobile-App
//
//  Created by Ritik Lingayat on 26/07/25.
//

import UIKit

class ReviewTableViewCell: UITableViewCell {
    @IBOutlet var lblcomments: UILabel!
    @IBOutlet var lblreviewpoint: UILabel!
    @IBOutlet var stackview: UIStackView!
    @IBOutlet var lbltimestemp: UILabel!
    @IBOutlet var imgview: UIImageView!
    @IBOutlet var lblname: UILabel!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        imgview.clipsToBounds = true
        imgview.layer.borderWidth = 1
        imgview.layer.borderColor = UIColor.lightGray.cgColor
    }
    
    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)
        
    }
    @IBOutlet weak var stackstars: UIStackView!
    
    func configreviewcell(reviewmodel: ReviewModel) {
        lblname.text = reviewmodel.name
        lblcomments.text = reviewmodel.comments
        lblreviewpoint.text = "\(reviewmodel.reviewpoint)"
        imgview.image = UIImage(named: reviewmodel.imageName)
        lbltimestemp.text = "\(reviewmodel.timestamp.timeAgoDisplay())"
        fillStars(for: reviewmodel.reviewpoint, in: stackstars)
    }
    
    func fillStars(for rating: Int, in stackView: UIStackView) {
        for (index, view) in stackView.arrangedSubviews.enumerated() {
            if let imageView = view as? UIImageView {
                if index < rating {
                    imageView.image = UIImage(systemName: "star.fill") // Filled star
                    imageView.tintColor = .systemYellow
                } else {
                    imageView.image = UIImage(systemName: "star") // Empty star
                    imageView.tintColor = .systemGray
                }
            }
        }
    }
}

