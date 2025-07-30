//
//  tableViewdelegate + Datasource.swift
//  Mobile-App
//
//  Created by Ritik Lingayat on 17/07/25.
//

import Foundation
import UIKit
extension AddCartViewController : UITableViewDelegate, UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        
        return app.arrCart.count
    }
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        
        let cell : ProductTableViewCell = tableView.dequeueReusableCell(withIdentifier: "ProductTableViewCell", for: indexPath) as! ProductTableViewCell
        //data fill in cell
        cell.objFavourite = app.arrCart[indexPath.row]
        cell.configureCellForCart(product: app.arrCart[indexPath.row])
        cell.onAddToCart =
        {
            self.calculateTotal()
        }
        
        //delte data from add to cart
        cell.deletedata = {
            app.arrCart.remove(at: indexPath.row)
            self.lblEmptycart.isHidden = !app.arrCart.isEmpty
            self.mainStack.isHidden = app.arrCart.isEmpty
            self.tblviewCart.reloadData()
            self.calculateTotal()
        }
        return cell
    }    
}
