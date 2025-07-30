//
//  UserLoginViewController.swift
//  StructureSearchProductUsingtableView
//
//  Created by Ritik Lingayat on 10/07/25.
//

import UIKit

class UserLoginViewController: UIViewController {
    @IBOutlet weak var emailtxt: UITextField!
    @IBOutlet weak var imgview: UIImageView!
    @IBOutlet weak var passtxt: UITextField!
    @IBOutlet weak var forgetbtn: UIButton!
    @IBOutlet weak var loginbtn: UIButton!
    @IBOutlet weak var registerbtn: UIButton!
    //create object of KeychainHelper here
    let keychain = KeychainHelper()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        self.title = "Log In"
        self.navigationItem.hidesBackButton = true
        self.navigationController?.navigationBar.isHidden = false
        //for pading of label that are in extension(distance form textfield)
        emailtxt.setPadding(left: 10, right: 10)
        passtxt.setPadding(left: 10, right: 10)
        
        //for make some design
        emailtxt.design()
        passtxt.design()
        
        //for conrner radius
        loginbtn.layer.cornerRadius = 8.0
        
    }
    
    //this is comming from tuch up inside from storyboard
    @IBAction func registrationBtnClick(_ sender: Any) {
        self.navigationController?.navigationBar.isHidden = true
        let storyboard = UIStoryboard(name: "UserStoryboard", bundle: nil)
        if let secondVC = storyboard.instantiateViewController(withIdentifier: "UserRegistrationViewController") as? UserRegistrationViewController{
            self.navigationController?.pushViewController(secondVC, animated: true)
        }
    }
    
    func isValidPassword(_ password: String) -> Bool {
        let passwordRegex = #"^(?=.*[A-Z])(?=.*[a-z])(?=.*\d)(?=.*[\W_]).{8,}$"#
        let passwordPredicate = NSPredicate(format: "SELF MATCHES %@", passwordRegex)
        return passwordPredicate.evaluate(with: password)
    }
    
    func isValidEmail(_ email: String) -> Bool {
        let emailRegEx = #"^[A-Z0-9a-z._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}$"#
        let emailPredicate = NSPredicate(format: "SELF MATCHES %@", emailRegEx)
        return emailPredicate.evaluate(with: email)
    }
    
    @IBAction func forgetBtnClick(_ sender: Any) {
        // Create alert controller
        let alertController = UIAlertController(title: "Forgot Password", message: "Enter your registered email", preferredStyle: .alert)
        // Add text field with placeholder
        alertController.addTextField { (textField) in
            textField.placeholder = "Email"
            textField.keyboardType = .emailAddress
        }
        let cancelAction = UIAlertAction(title: "Cancel", style: .destructive, handler: nil)
        let submitAction = UIAlertAction(title: "Submit", style: .default) { _ in
            if let email = alertController.textFields?.first?.text, !email.isEmpty {
                print("Submitted Email: \(email)")
            } else {
                UIAlertController.showAlert(title: "Missing Email", message: "Please enter your email address.", viewController: self)
            }
        }
        alertController.addAction(cancelAction)
        alertController.addAction(submitAction)
        self.present(alertController, animated: true, completion: nil)
    }
    
    @IBAction func loginBtnClick(_ sender: Any) {
        let email = emailtxt.text ?? ""
        let pass = passtxt.text ?? ""
        
        if email.isEmpty {
            //create extention for alert
            UIAlertController.showAlert(title: "Error", message: "Enter Email", viewController: self)
        }
        if !isValidEmail(email) {
            UIAlertController.showAlert(
                title: "Invalid Email",
                message: "Please enter a valid email address.",
                viewController: self
            )
            return
        }
        if pass.isEmpty {
            UIAlertController.showAlert(title: "Error", message: "Enter password", viewController: self)
        }
        if !isValidPassword(pass) {
            UIAlertController.showAlert(
                title: "Invalid Password",
                message: """
                        Password must be at least 8 characters long,
                        contain at least 1 uppercase letter,
                        1 lowercase letter, 1 number, and 1 special character.
                        """,
                viewController: self
            )
            return
        }
        KeychainHelper.save(key: "LoginStatus", value: "true")
        if KeychainHelper.get(key: "LoginStatus") == "true" {
            let storyboard = UIStoryboard(
                name: "ProductStorybord",
                bundle: nil
            )
            if let vc = storyboard.instantiateViewController(
                withIdentifier: "ProductViewController"
            ) as? ProductViewController {
                self.navigationController?.pushViewController(
                    vc,
                    animated: true
                )
            }
        }
    }
}

