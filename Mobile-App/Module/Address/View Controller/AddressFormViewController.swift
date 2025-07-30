//
//  AddressFormViewController.swift
//  Mobile-App
//
//  Created by Ritik Lingayat on 17/07/25.
//

import UIKit

class AddressFormViewController: UIViewController {
    
    @IBOutlet weak var firstNametxt: UITextField!
    @IBOutlet weak var lastNametxt: UITextField!
    @IBOutlet weak var emailtxt: UITextField!
    @IBOutlet weak var mobletxt: UITextField!
    @IBOutlet weak var dobtxt: UITextField!
    @IBOutlet weak var statetxt: UITextField!
    @IBOutlet weak var citytxt: UITextField!
    @IBOutlet weak var Address1txt: UITextField!
    @IBOutlet weak var Address2: UITextField!
    @IBOutlet weak var pincodetxt: UITextField!
    @IBOutlet weak var submitbtn: UIButton!
    @IBOutlet weak var scrollView: UIScrollView!
    var editableAddress: Address?
    var addressIndex: Int?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        self.title = "Add Address"
        firstNametxt.setPadding(left: 10, right: 10)
        lastNametxt.setPadding(left: 10, right: 10)
        emailtxt.setPadding(left: 10, right: 10)
        mobletxt.setPadding(left: 10, right: 10)
        dobtxt.setPadding(left: 10, right: 10)
        statetxt.setPadding(left: 10, right: 10)
        citytxt.setPadding(left: 10, right: 10)
        Address1txt.setPadding(left: 10, right: 10)
        Address2.setPadding(left: 10, right: 10)
        pincodetxt.setPadding(left: 10, right: 10)
        
        firstNametxt.design()
        lastNametxt.design()
        emailtxt.design()
        mobletxt.design()
        dobtxt.design()
        statetxt.design()
        citytxt.design()
        Address1txt.design()
        Address2.design()
        pincodetxt.design()
        scrollView.contentSize = CGSize(width: view.frame.width, height: 2000)
    
        if let address = editableAddress {
            firstNametxt.text = address.strFirstName
            lastNametxt.text = address.strLastName
            emailtxt.text = address.strEmail
            mobletxt.text = address.strMobile
            
            if let dob = address.strDOB {
                    dobtxt.text = "\(dob)"
                }
        
            statetxt.text = address.strState
            citytxt.text = address.strCity
            Address1txt.text = address.strAddress1
            Address2.text = address.strAddress2
            if let pinCode = address.strPinCode {
                   pincodetxt.text = "\(pinCode)"
               }
            submitbtn.setTitle("Update Address", for: .normal)
            self.title = "Update Addresss"
        }
        submitbtn.layer.cornerRadius = 8.0
        
    }
    
    @IBAction func submitbtnClick(_ sender: Any)
    {
        if let errorMessage = validateForm() {
                UIAlertController.showAlert(title: "Error", message: errorMessage, viewController: self)
                return
            }
        
        if editableAddress != nil {
            editableAddress?.strFirstName = firstNametxt.text ?? ""
            editableAddress?.strLastName = lastNametxt.text ?? ""
            editableAddress?.strEmail = emailtxt.text ?? ""
            editableAddress?.strMobile = mobletxt.text ?? ""
            editableAddress?.strDOB = Int(dobtxt.text ?? "") ?? 0
            editableAddress?.strState = statetxt.text ?? ""
            editableAddress?.strAddress1 = Address1txt.text ?? ""
            editableAddress?.strAddress2 = Address2.text ?? ""
            editableAddress?.strCity = citytxt.text ?? ""
            editableAddress?.strPinCode = Int(pincodetxt.text ?? "") ?? 0
        }
        else {
            
            let obj = Address(strFirstName: firstNametxt.text ?? "", strLastName: lastNametxt.text ?? "", strEmail: emailtxt.text ?? "", strDOB: Int(dobtxt.text ?? "") ?? 0, strState: statetxt.text ?? "", strCity: citytxt.text ?? "", strAddress1: Address1txt.text ?? "", strAddress2: Address2.text ?? "", strPinCode: Int(pincodetxt.text ?? "") ?? 0, strMobile: mobletxt.text ?? "")
                arrAddressList.append(obj)
        }
        self.navigationController?.popViewController(animated: true)
    }
    
    func validateForm() -> String? {
        if (firstNametxt.text ?? "").isEmpty {
            return "Please enter your first name."
        }
        if (lastNametxt.text ?? "").isEmpty {
            return "Please enter your last name."
        }
        if (emailtxt.text ?? "").isEmpty {
            return "Please enter your email."
        }
        if (mobletxt.text ?? "").isEmpty {
            return "Please enter your mobile number."
        }
        if (dobtxt.text ?? "").isEmpty {
            return "Please enter your Age ."
        }
        if Int(dobtxt.text ?? "") == nil {
            return "Age must be a number."
        }
        if (statetxt.text ?? "").isEmpty {
            return "Please enter your state."
        }
        if (citytxt.text ?? "").isEmpty {
            return "Please enter your city."
        }
        if (Address1txt.text ?? "").isEmpty {
            return "Please enter address line 1."
        }
        if (Address2.text ?? "").isEmpty {
            return "Please enter Address line 2."
        }
        if (pincodetxt.text ?? "").isEmpty {
            return "Please enter Pin Code."
        }
        if Int(pincodetxt.text ?? "") == nil {
            return " pin code must be a number."
        }
        return nil
    }
}
