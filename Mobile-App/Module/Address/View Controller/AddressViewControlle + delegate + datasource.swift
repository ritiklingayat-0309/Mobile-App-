//
//  AddressViewControlle + delegate + datasource.swift
//  Mobile-App
//
//  Created by Ritik Lingayat on 17/07/25.
//

import Foundation
import UIKit

extension AddressViewController: UITableViewDelegate, UITableViewDataSource
{
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return arrAddressList.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        
        let cell : AddressTableViewCell = tableView.dequeueReusableCell(withIdentifier: "AddressTableViewCell", for: indexPath) as! AddressTableViewCell
        
        cell.editBtnClick = {
            let storyboard = UIStoryboard(name: "UserStoryboard", bundle: nil)
            if let secondVC = storyboard.instantiateViewController(withIdentifier: "AddressFormViewController") as? AddressFormViewController{
                secondVC.editableAddress = arrAddressList[indexPath.row]
                self.navigationController?.pushViewController(secondVC, animated: true)
            }
        }
        
        cell.deleteBtnClick = {
            arrAddressList.remove(at: indexPath.row)
            self.lblEmptyAddress.isHidden = !arrAddressList.isEmpty
            self.tblAddressList.reloadData()
        }
        
        let obj = arrAddressList[indexPath.row]
        cell.configCell(address: obj)
        return cell
    }
}

