//
//  ContactUsViewController.swift
//  StructureSearchProductUsingtableView
//
//  Created by Ritik Lingayat on 11/07/25.
//

import UIKit

class ContactUsViewController: UIViewController {
    @IBOutlet weak var cbtn: UIButton!
    @IBOutlet weak var ctextlbl: UITextView!
    @IBOutlet weak var cmaillbl: UITextField!
    @IBOutlet weak var cuserNamelbl: UITextField!
    let placeHolder  = "Enter the message here...."
    
    override func viewDidLoad() {
        super.viewDidLoad()
        self.title = "Contact Us"
        self.navigationItem.hidesBackButton = false
        self.navigationController?.navigationBar.isHidden = false
        
        cuserNamelbl.design()
        cmaillbl.design()
        ctextlbl.design()
        
        cmaillbl.setPadding(left: 10, right: 10)
        cuserNamelbl.setPadding(left : 10 , right: 10)
        
        ctextlbl.text = placeHolder
        ctextlbl.textColor = .lightGray
        ctextlbl.textContainerInset = UIEdgeInsets(top: 10, left: 10, bottom: 10, right: 10)
        ctextlbl.delegate = self
        //for rounded button
        cbtn.layer.cornerRadius = 8.0
    }
    
    @IBAction func submitMes(_ sender: Any) {
        let name = cuserNamelbl.text ?? ""
        let mail = cmaillbl.text ?? ""
        let meassage = ctextlbl.text ?? ""
        
        if(name.isEmpty) {
            UIAlertController.showAlert(title: "Error", message: "Enter Name",viewController :self)
        } else if(mail.isEmpty) {
            UIAlertController.showAlert(title: "Error", message: "Enter Mail",viewController :self)
        }
        if !mail.isValidEmail {
            UIAlertController.showAlert(
                title: "Invalid Email",
                message: "Please enter a valid email address.",
                viewController: self
            )
            return
        }
        else if(meassage.isEmpty) {
            UIAlertController.showAlert(title: "Error", message: "Enter Message",viewController :self)
        }
        else {
            UIAlertController.showAlert(title: "success", message: " Message Send",viewController :self)
        }
    }
}

extension ContactUsViewController : UITextViewDelegate {
    
    func textViewDidBeginEditing(_ textView: UITextView) {
        if textView.text == placeHolder {
            textView.text = ""
            textView.textColor = .black
        }
    }
    func textViewDidEndEditing(_ textView: UITextView) {
        if textView.text.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty {
            textView.text = placeHolder
            textView.textColor = .lightGray
        }
    }
}




