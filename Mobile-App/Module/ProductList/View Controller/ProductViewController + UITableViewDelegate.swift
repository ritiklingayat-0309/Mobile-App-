//
//  ProductViewController + UITableViewDelegate.swift
//  StructureSearchProductUsingtableView
//
//  Created by Ritik Lingayat on 10/07/25.
//

import Foundation
import UIKit


extension ProductViewController: UITableViewDelegate {
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        print("did selected row \(indexPath)")
        let storyboard = UIStoryboard(name: "ProductStorybord", bundle: nil)
        if let plvc = storyboard.instantiateViewController(withIdentifier: "ProductDetailsViewController") as? ProductDetailsViewController {
            plvc.product = filterarrList[indexPath.row]
            self.navigationController?.pushViewController(plvc, animated: true)
        }
    }
}

extension ProductViewController: UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return filterarrList.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell : ProductTableViewCell = tableView.dequeueReusableCell(withIdentifier: "ProductTableViewCell", for: indexPath) as! ProductTableViewCell
        let currentRow = indexPath.row
        cell.objFavourite = filterarrList[indexPath.row]
        cell.configureCell(product: filterarrList[indexPath.row])
        cell.btnDeleteProduct.isHidden = true
        cell.showAlert = {
            UIAlertController.showAlert(title: "Success", message: "Product Added in Cart", viewController: self)
        }
        cell.onUpdate = {
            self.updateCartBadge()
        }
        let product = filterarrList[indexPath.row]
        cell.objFavourite = product
        cell.configureCell(product : product)
        if objRedirect == .WishList {
            cell.btnDeleteWishlistClick = {
                if let indexInAppWishlist = app.arrWishlist.firstIndex(where: { $0.id == product.id }) {
                    app.arrWishlist.remove(at: indexInAppWishlist)
                }
                
                if currentRow < self.filterarrList.count {
                    self.filterarrList.remove(at: currentRow)
                    self.tblview.reloadData()
                    self.lblEmptyWishlist.isHidden = !self.filterarrList.isEmpty
                }
            }
        }
        return cell
    }
}

extension ProductViewController : UITextFieldDelegate {
    func textFieldDidChangeSelection(_ textField: UITextField) {
        let serachText = textField.text ?? ""
        if serachText.isEmpty {
            filterarrList = arrProductList
        }
        else {
            filterarrList = arrProductList.filter{
                $0.strName.lowercased().contains(serachText.lowercased())
            }
        }
        tblview.reloadData()
    }
}
