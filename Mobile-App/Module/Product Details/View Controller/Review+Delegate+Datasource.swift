//
//  Review+Delegate+Datasource.swift
//  Mobile-App
//
//  Created by Ritik Lingayat on 26/07/25.
//

import Foundation
import UIKit

extension ProductDetailsViewController :UITableViewDelegate, UITableViewDataSource
{
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return arrReview.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell : ReviewTableViewCell = tableView.dequeueReusableCell(withIdentifier: "ReviewTableViewCell", for: indexPath) as! ReviewTableViewCell
        cell.configreviewcell(reviewmodel: arrReview[indexPath.row])
        return cell
    }
}
