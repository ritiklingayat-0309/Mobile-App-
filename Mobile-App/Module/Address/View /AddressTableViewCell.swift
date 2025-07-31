//
//  AddressTableViewCell.swift
//  Mobile-App
//
//  Created by Ritik Lingayat on 17/07/25.
//

import UIKit

class AddressTableViewCell: UITableViewCell {
    @IBOutlet weak var firstNamelbl: UILabel!
    @IBOutlet weak var lastNamelbl: UILabel!
    @IBOutlet weak var emaillbl: UILabel!
    @IBOutlet weak var moblilnolbl: UILabel!
    @IBOutlet weak var doblbl: UILabel!
    @IBOutlet weak var statelbl: UILabel!
    @IBOutlet weak var citylbl: UILabel!
    @IBOutlet weak var add1lbl: UILabel!
    @IBOutlet weak var add2lbl: UILabel!
    @IBOutlet weak var pincodelbl: UILabel!
    @IBOutlet weak var btnEdit: UIButton!
    @IBOutlet weak var btnDelete: UIButton!
    
    //clouser
    var editBtnClick: (() -> Void) = {}
    var deleteBtnClick: (() -> Void) = {}
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }
    
    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)
    }
    
    @IBAction func editBtnClick(_ sender: Any) {
        print("edit")
        editBtnClick()
    }
    
    @IBAction func deleteBtnClick(_ sender: Any) {
        print("delete button click")
        deleteBtnClick()
    }
    
    func configCell(address : Address)
    {
        firstNamelbl.text = "First Name: \(address.strFirstName ?? "")"
        lastNamelbl.text = "Last Name: \(address.strLastName ?? "")"
        emaillbl.text = "Email: \(address.strEmail ?? "")"
        moblilnolbl.text = "Mobile: \(address.strMobile ?? "")"
        doblbl.text = "Age :\(address.strDOB ?? 0 )"
        statelbl.text = "State: \(address.strState ?? "")"
        citylbl.text = "City: \(address.strCity ?? "")"
        add1lbl.text = "Address 1: \(address.strAddress1 ?? "")"
        add2lbl.text = "Address 2: \(address.strAddress2 ?? "")"
        pincodelbl.text = "Pincode: \(address.strPinCode ?? 0)"
    }
}
