//
//  UserRegistrationViewController.swift
//  StructureSearchProductUsingtableView
//
//  Created by Ritik Lingayat on 10/07/25.
//

import CoreData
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
    @IBOutlet weak var imgView: UIImageView!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        let tabGesture = UITapGestureRecognizer(target: self, action: #selector(imgeTab))
        imgView.addGestureRecognizer(tabGesture)
        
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
    
    @objc func imgeTab() {
        let pickerController = UIImagePickerController()
        pickerController.delegate = self
        pickerController.allowsEditing = true
        present(pickerController, animated: true)
        
    }
    
    @IBAction func calenderBtnClick(_ sender: Any) {
//        datapic.isHidden = false
//       btnSubmitData.isHidden = false
        let datePicker = UIDatePicker()
                   datePicker.datePickerMode = .date
                   datePicker.maximumDate = Date()
                   datePicker.preferredDatePickerStyle = .wheels
              let alert = UIAlertController(title: "Select Date of Birth", message: "\n\n\n\n\n\n\n\n\n", preferredStyle: .actionSheet)
                 alert.isModalInPresentation = true
                 datePicker.frame = CGRect(x: 0, y: 30, width: alert.view.bounds.width - 20, height: 200)
                 alert.view.addSubview(datePicker)
                 let ok = UIAlertAction(title: "Done", style: .default) { _ in
                     let formatter = DateFormatter()
                     formatter.dateFormat = "dd-MM-yyyy"
                     self.lblDob.text = formatter.string(from: datePicker.date)
                     self.lblDob.textColor = .black
                 }
                 let cancel = UIAlertAction(title: "Cancel", style: .cancel, handler: nil)
                 alert.addAction(ok)
                 alert.addAction(cancel)
                 self.present(alert, animated: true, completion: nil)

        
    }
    
    @IBAction func submitDateClick(_ sender: Any) {
//        datapic.isHidden = true
//        btnSubmitData.isHidden = true
//        let formatter = DateFormatter()
//        formatter.dateFormat = "dd/MM/yyyy"
//        let selectedDate = formatter.string(from: datapic.date)
//        lblDob.text = "\(selectedDate)"
    }
    
    //tuch up inside method for validataion
    @IBAction func userRegistration(_ sender: Any) {
        //take data from filed
        let username = userNametxt.text ?? ""
        let email = userMailtxt.text ?? ""
        let password = userPassTxt.text ?? ""
        let confirmPassword = userConfimPasstxt.text ?? ""
        
        
        guard let appDelegate = UIApplication.shared.delegate as? AppDelegate else { return }
        let context = appDelegate.persistentContainer.viewContext
        
        let user = NSEntityDescription.insertNewObject(forEntityName: "User_Registration", into: context)
        
        user.setValue(username, forKey: "username")
        user.setValue(email, forKey: "email")
        user.setValue(password, forKey: "password")
        user.setValue(lblDob.text ?? "", forKey: "dob")
        
        // Convert UIImage to Data
        if let image = imgView.image, let imageData = image.jpegData(compressionQuality: 0.8) {
            user.setValue(imageData, forKey: "profileImage")
        }
        
        do {
                    try context.save()
                    print("✅ User registered successfully with image.")
                } catch {
                    print("❌ Failed to save user: \(error.localizedDescription)")
                }
       
        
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
