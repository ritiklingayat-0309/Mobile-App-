//
//  UserRegistrationViewController.swift
//  StructureSearchProductUsingtableView
//
//  Created by Ritik Lingayat on 10/07/25.
//

import UIKit

class UserRegistrationViewController: UIViewController {
    @IBOutlet weak var viewOfDataBtn: UIView!
    @IBOutlet weak var lblDob: UILabel!
    @IBOutlet weak var btnCalender: UIButton!
    @IBOutlet weak var datapic: UIDatePicker!
    @IBOutlet weak var btnSubmitData: UIButton!
    @IBOutlet weak var userNametxt: UITextField!
    @IBOutlet weak var userMailtxt: UITextField!
    @IBOutlet weak var userPassTxt: UITextField!
    @IBOutlet weak var userConfimPasstxt: UITextField!
    @IBOutlet weak var registrationbtn: UIButton!
    var objRedirect2 : PageType = .Register
    @IBOutlet weak var ViewFordate: UIView!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        if objRedirect2 == .EditProfile {
            //edit profile use the Same UI
            self.title = "Edit Profile"
            registrationbtn.setTitle("Update", for: .normal)
        } else {
            self.title = "Registration"
            self.navigationItem.hidesBackButton = false
            self.navigationController?.navigationBar.isHidden = false
        }

        userNametxt.design()
        userMailtxt.design()
        userPassTxt.design()
        userConfimPasstxt.design()
        lblDob.textColor = .lightGray
        ViewFordate.design()
        //for button rounded
        registrationbtn.layer.cornerRadius = 8.0
        userNametxt.setPadding(left:10, right: 10)
        userMailtxt.setPadding(left:10, right: 10)
        userPassTxt.setPadding(left:10, right: 10)
        userConfimPasstxt.setPadding(left:10, right: 10)
    }
    
    @IBAction func calenderBtnClick(_ sender: Any) {
        datapic.isHidden = false
        btnSubmitData.isHidden = false
    }
    
    @IBAction func submitDateClick(_ sender: Any) {
        datapic.isHidden = true
        btnSubmitData.isHidden = true
        let formatter = DateFormatter()
        formatter.dateFormat = "dd/MM/yyyy"
        let selectedDate = formatter.string(from: datapic.date)
        lblDob.text = "\(selectedDate)"
    }
    
    //tuch up inside method for validataion
    @IBAction func userRegistration(_ sender: Any) {
        //take data from filed
        let username = userNametxt.text ?? ""
        let email = userMailtxt.text ?? ""
        let password = userPassTxt.text ?? ""
        let confirmPassword = userConfimPasstxt.text ?? ""
        
        //apply validation
        if email.isEmpty && password.isEmpty && confirmPassword.isEmpty && username.isEmpty {
            UIAlertController.showAlert(title: "Missing Info", message: "All fields are requireed",viewController: self)
        }
        else if password.isEmpty && confirmPassword.isEmpty && username.isEmpty {
            UIAlertController.showAlert(title: "Missing Info", message: "Please enter your username password and confirm password.",viewController: self)
        }
        
        else if email.isEmpty && confirmPassword.isEmpty && username.isEmpty {
            UIAlertController.showAlert(title: "Missing Info", message: "Please enter your username email and confirm password.",viewController: self)
        }
        
        else if email.isEmpty && password.isEmpty && username.isEmpty {
            UIAlertController.showAlert(title: "Missing Info", message: "Please enter your username email and password.",viewController: self)
        }
        
        else if email.isEmpty && password.isEmpty && confirmPassword.isEmpty {
            UIAlertController.showAlert(title: "Missing Info", message: "Please enter your email password and confirm password.",viewController: self)
        }
        
        else if username.isEmpty && email.isEmpty {
            UIAlertController.showAlert(title: "Missing Info", message: "Please enter your  username and email.",viewController: self)
        }
        
        else if username.isEmpty && password.isEmpty {
            UIAlertController.showAlert(title: "Missing Info", message: "Please enter your  username and password.",viewController: self)
        }
        
        else if username.isEmpty && confirmPassword.isEmpty {
            UIAlertController.showAlert(title: "Missing Info", message: "Please enter your  username and confirm password.",viewController: self)
        }
        
        else if email.isEmpty && password.isEmpty {
            UIAlertController.showAlert(title: "Missing Info", message: "Please enter your  email and password.",viewController: self)
        }
        
        else if email.isEmpty && confirmPassword.isEmpty {
            UIAlertController.showAlert(title: "Missing Info", message: "Please enter your  email and confirm password.",viewController: self)
        }
        
        else if password.isEmpty && confirmPassword.isEmpty {
            UIAlertController.showAlert(title: "Missing Info", message: "Please enter your  password and confirm password.",viewController: self)
        }
        
        else if username.isEmpty {
            UIAlertController.showAlert(title: "UserName Is Missing", message: "Please enter your username",viewController: self)
        }
        
        else if confirmPassword.isEmpty {
            UIAlertController.showAlert(title: "Confirm Password Is Missing", message: "Please enter your confirm password",viewController: self)
        }
        
        else if email.isEmpty {
            UIAlertController.showAlert(title: "Email Is Missing", message: "Please enter your email",viewController: self)
        }
        
        else if password.isEmpty {
            UIAlertController.showAlert(title: "Password is Missing", message: "Please enter your password",viewController: self)
        }
        
        else {
            if confirmPassword != password {
                UIAlertController.showAlert(title: "Passwords Do Not Match", message: "password and confirm password fields must be same, Please try again", viewController: self)
            }
            else {
                self.title = "Registration"
                self.navigationItem.hidesBackButton = false
                self.navigationController?.navigationBar.isHidden = false
                
                let storyboard = UIStoryboard(name: "ProductStorybord", bundle: nil)
                if let secondVC = storyboard.instantiateViewController(withIdentifier: "ProductViewController") as? ProductViewController{
                    self.navigationController?.pushViewController(secondVC, animated: true)
                }
            }
            
        }
    }
    
}
