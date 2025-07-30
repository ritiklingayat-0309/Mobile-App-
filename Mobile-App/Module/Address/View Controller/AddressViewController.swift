//
//  AddressViewController.swift
//  Mobile-App
//
//  Created by Ritik Lingayat on 17/07/25.
//

import UIKit

var arrAddressList: [Address] = []

class AddressViewController: UIViewController {
    @IBOutlet weak var newAddresbtn: UIButton!
    @IBOutlet weak var lblEmptyAddress: UILabel!
    @IBOutlet weak var tblAddressList: UITableView!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        //for set title
        self.title = "Address list "
        //register table
        tblAddressList.register(UINib(nibName: "AddressTableViewCell", bundle: nil), forCellReuseIdentifier: "AddressTableViewCell")
    }
    
    override func viewDidAppear(_ animated: Bool) {
        if arrAddressList.count == 0 {
            lblEmptyAddress.isHidden = false
            tblAddressList.isHidden = true
        }
        else
        {
            lblEmptyAddress.isHidden = true
            tblAddressList.isHidden = false
        }
        newAddresbtn.layer.cornerRadius = 8.0
        tblAddressList.reloadData()
    }
    
    @IBAction func AddNewAddreBtnClick(_ sender: Any)
    {
        let storyboard = UIStoryboard(name: "UserStoryboard", bundle: nil)
        if let secondVC = storyboard.instantiateViewController(withIdentifier: "AddressFormViewController") as? AddressFormViewController{
            self.navigationController?.pushViewController(secondVC, animated: true)
        }
    }
}


