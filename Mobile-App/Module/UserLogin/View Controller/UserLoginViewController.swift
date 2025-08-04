//
//  UserLoginViewController.swift
//  StructureSearchProductUsingtableView
//
//  Created by Ritik Lingayat on 10/07/25.
//

import UIKit
import CoreData

class UserLoginViewController: UIViewController {

    @IBOutlet weak var emailtxt: UITextField!
    @IBOutlet weak var imgview: UIImageView!
    @IBOutlet weak var passtxt: UITextField!
    @IBOutlet weak var forgetbtn: UIButton!
    @IBOutlet weak var loginbtn: UIButton!
    @IBOutlet weak var registerbtn: UIButton!

    let keychain = KeychainHelper()

    override func viewDidLoad() {
        super.viewDidLoad()

        self.title = "Log In"
        self.navigationItem.hidesBackButton = true
        self.navigationController?.navigationBar.isHidden = false

        // Padding and styling
        emailtxt.setPadding(left: 10, right: 10)
        passtxt.setPadding(left: 10, right: 10)

        emailtxt.design()
        passtxt.design()

        loginbtn.layer.cornerRadius = 8.0
    }

    @IBAction func registrationBtnClick(_ sender: Any) {
        self.navigationController?.navigationBar.isHidden = true
        let storyboard = UIStoryboard(name: "UserStoryboard", bundle: nil)
        if let secondVC = storyboard.instantiateViewController(withIdentifier: "UserRegistrationViewController") as? UserRegistrationViewController {
            self.navigationController?.pushViewController(secondVC, animated: true)
        }
    }

    @IBAction func forgetBtnClick(_ sender: Any) {
        let alertController = UIAlertController(title: "Forgot Password", message: "Enter your registered email", preferredStyle: .alert)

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

        // Validation
        guard !email.isEmpty else {
            UIAlertController.showAlert(title: "Error", message: "Enter Email", viewController: self)
            return
        }

        guard email.isValidEmail else {
            UIAlertController.showAlert(title: "Invalid Email", message: "Please enter a valid email address.", viewController: self)
            return
        }

        guard !pass.isEmpty else {
            UIAlertController.showAlert(title: "Error", message: "Enter password", viewController: self)
            return
        }

        guard pass.isValidPassword else {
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

        // Core Data fetch by email
        guard let appDelegate = UIApplication.shared.delegate as? AppDelegate else { return }
        let context = appDelegate.persistentContainer.viewContext

        let fetchRequest = NSFetchRequest<NSManagedObject>(entityName: "User_Registration")
        fetchRequest.predicate = NSPredicate(format: "email == %@", email)

        do {
            let users = try context.fetch(fetchRequest)

            if let user = users.first {
                let savedPassword = user.value(forKey: "password") as? String ?? ""

                if savedPassword == pass {
                    // ✅ Login success
                    KeychainHelper.save(key: "LoginStatus", value: "true")
                    KeychainHelper.save(key: "currentUserEmail", value: email)

                    let storyboard = UIStoryboard(name: "ProductStorybord", bundle: nil)
                    if let vc = storyboard.instantiateViewController(withIdentifier: "ProductViewController") as? ProductViewController {
                        self.navigationController?.pushViewController(vc, animated: true)
                    }
                } else {
                    // ❌ Wrong password
                    UIAlertController.showAlert(title: "Login Failed", message: "Incorrect password.", viewController: self)
                }

            } else {
                // ❌ Email not found
                UIAlertController.showAlert(title: "User Not Found", message: "Please register or create an account first.", viewController: self)
            }

        } catch {
            print("❌ Core Data fetch failed: \(error.localizedDescription)")
            UIAlertController.showAlert(title: "Error", message: "Something went wrong. Please try again later.", viewController: self)
        }
    }
}
