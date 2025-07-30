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
        cell.firstNamelbl.text = "First Name: \(obj.strFirstName ?? "")"
        cell.lastNamelbl.text = "Last Name: \(obj.strLastName ?? "")"
        cell.emaillbl.text = "Email: \(obj.strEmail ?? "")"
        cell.moblilnolbl.text = "Mobile: \(obj.strMobile ?? "")"
        cell.doblbl.text = "Age :\(obj.strDOB ?? 0 )"
        cell.statelbl.text = "State: \(obj.strState ?? "")"
        cell.citylbl.text = "City: \(obj.strCity ?? "")"
        cell.add1lbl.text = "Address 1: \(obj.strAddress1 ?? "")"
        cell.add2lbl.text = "Address 2: \(obj.strAddress2 ?? "")"
        cell.pincodelbl.text = "Pincode: \(obj.strPinCode ?? 0)"
        return cell
    }
}

