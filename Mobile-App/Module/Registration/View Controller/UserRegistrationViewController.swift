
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
    func fetchAllUsersFromCoreData() {
        guard let appDelegate = UIApplication.shared.delegate as? AppDelegate else { return }
        let context = appDelegate.persistentContainer.viewContext
        let fetchRequest = NSFetchRequest<NSManagedObject>(entityName: "User_Registration")

        do {
            let users = try context.fetch(fetchRequest)
            print("🔍 Total users found: \(users.count)")
            
            for (index, user) in users.enumerated() {
                let username = user.value(forKey: "username") as? String ?? "No Name"
                let email = user.value(forKey: "email") as? String ?? "No Email"
                let password = user.value(forKey: "password") as? String ?? "No Password"
                let dob = user.value(forKey: "dob") as? String ?? "No DOB"
                let imageData = user.value(forKey: "profileImage") as? Data
                
                print("""
                    📄 User \(index + 1):
                    Username: \(username)
                    Email: \(email)
                    Password: \(password)
                    DOB: \(dob)
                    Image: \(imageData != nil ? "✅ Exists" : "❌ Not found")
                    """)
            }
        } catch {
            print("❌ Failed to fetch users: \(error.localizedDescription)")
        }
    }

    
    @IBAction func submitDateClick(_ sender: Any) {
        
    }
    
    //tuch up inside method for validataion
    @IBAction func userRegistration(_ sender: Any) {
        //take data from filed
        let username = userNametxt.text ?? ""
        let email = userMailtxt.text ?? ""
        let password = userPassTxt.text ?? ""
        let confirmPassword = userConfimPasstxt.text ?? ""
        
        
        //apply validation
        if username.isEmpty {
            UIAlertController.showAlert(title: "Missing Info", message: "Please enter user Name  ", viewController: self)
        }
        if email.isEmpty {
            UIAlertController.showAlert(title: "Missing Info", message: "Please enter your email ",viewController: self)
        }
        if !email.isValidEmail {
            UIAlertController.showAlert(
                title: "Invalid Email",
                message: "Please enter a valid email address.",
                viewController: self
            )
            return
        }
        if password.isEmpty {
            UIAlertController.showAlert(title: "Missing Info", message: "Please enter Password",viewController: self)
        }
        if !password.isValidPassword {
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
        
        if confirmPassword.isEmpty {
            UIAlertController.showAlert(title: "Missing Info", message: "Please enter confirm password.",viewController: self)
        }
        else {
            if confirmPassword != password {
                UIAlertController.showAlert(title: "Passwords Do Not Match", message: "password and confirm password fields must be same, Please try again", viewController: self)
            }
            else {
                
                guard let appDelegate = UIApplication.shared.delegate as? AppDelegate else { return }
                let context = appDelegate.persistentContainer.viewContext
                let fetchRequest = NSFetchRequest<NSFetchRequestResult>(entityName: "User_Registration")
                fetchRequest.predicate = NSPredicate(format: "email == %@", email)
                do {
                    let existingUsers = try context.fetch(fetchRequest)
                    if !existingUsers.isEmpty {
                        UIAlertController.showAlert(title: "Email Exists", message: "This email is already registered.", viewController: self)
                        return
                    }
                } catch {
                    print(" Error checking existing email: \(error)")
                }
                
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
                    fetchAllUsersFromCoreData()
                } catch {
                    print("❌ Failed to save user: \(error.localizedDescription)")
                    UIAlertController.showAlert(title: "Error", message: "Something went wrong while saving.", viewController: self)
                }
                
                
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
