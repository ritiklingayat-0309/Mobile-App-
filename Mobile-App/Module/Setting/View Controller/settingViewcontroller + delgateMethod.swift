//
//  settingViewcontroller + delgateMethod.swift
//  StructureSearchProductUsingtableView
//
//  Created by Ritik Lingayat on 11/07/25.
//

import Foundation
import UIKit
import CoreData


//for wishlist data
var arrWishList : [Product] = []

extension SettingViewController: UITableViewDelegate {
    
    override open func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        
        if isUserLoggedIn(), let image = fetchUserProfileImage() {
            let resizedImage = image.resize(to: CGSize(width: 32, height: 32))?.circleMasked()
            
            let imageView = UIImageView(image: resizedImage)
            imageView.contentMode = .scaleAspectFit
            imageView.clipsToBounds = true
            imageView.isUserInteractionEnabled = true
            
            let tapGesture = UITapGestureRecognizer(target: self, action: #selector(showUserProfile))
            imageView.addGestureRecognizer(tapGesture)
            
            let barButtonItem = UIBarButtonItem(customView: imageView)
            navigationItem.rightBarButtonItem = barButtonItem
        } else {
            navigationItem.rightBarButtonItem = UIBarButtonItem(
                title: "Login",
                style: .plain,
                target: self,
                action: #selector(showLoginScreen)
            )
        }
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        
        switch arrSectionData[indexPath.section].SectionHeaderarr[indexPath.row].intsTag {
        case 0:
            let storyboard = UIStoryboard(name: "SettingStoryboard", bundle: nil)
            if let plvc = storyboard.instantiateViewController(withIdentifier: "WebViewViewController") as? WebViewViewController {
                plvc.objPageType = .AboutUs
                self.navigationController?.pushViewController(plvc, animated: true)
            }
            break
            
        case 1:
            let storyboard = UIStoryboard(name: "SettingStoryboard", bundle: nil)
            if let plvc = storyboard.instantiateViewController(withIdentifier: "WebViewViewController") as? WebViewViewController {
                plvc.objPageType = .PrivacyPolicy
                self.navigationController?.pushViewController(plvc, animated: true)
            }
            break
            
        case 2:
            let storyboard = UIStoryboard(name: "SettingStoryboard", bundle: nil)
            if let plvc = storyboard.instantiateViewController(withIdentifier: "WebViewViewController") as? WebViewViewController {
                plvc.objPageType = .TermsAndConditions
                self.navigationController?.pushViewController(plvc, animated: true)
                
            }
            break
            
        case 3:
            let storyboard = UIStoryboard(name: "SettingStoryboard", bundle: nil)
            if let plvc = storyboard.instantiateViewController(withIdentifier: "ContactUsViewController") as? ContactUsViewController {
                
                self.navigationController?.pushViewController(plvc, animated: true)
                
            }
            break
            
        case 4:
            let storyboard = UIStoryboard(name: "ProductStorybord", bundle: nil)
            if let plvc = storyboard.instantiateViewController(withIdentifier: "ProductViewController") as? ProductViewController
            {
                plvc.filterarrList = app.arrWishlist
                plvc.objRedirect = .WishList
                self.navigationController?.pushViewController(plvc, animated: true)
            }
            break
            
        case 5:
            let storyboard = UIStoryboard(name: "UserStoryboard", bundle: nil)
            if let plvc = storyboard.instantiateViewController(withIdentifier: "UserRegistrationViewController") as? UserRegistrationViewController {
                plvc.objRedirect2 = .EditProfile
                self.navigationController?.pushViewController(plvc, animated: true)
                
            }
            break
            
        case 6:
            showAlert(title: "Loin Out", message: "Are you sure you want to logout?")
            break
            
        default:
            break
        }
        
    }
    
    func showAlert(title: String, message: String) {
        let alert = UIAlertController(title: title, message: message, preferredStyle: .alert)
        
        //remove from session
        //        UserDefaults.standard.removeObject(forKey: "LoginStatus")
        //        UserDefaults.standard.synchronize()
        KeychainHelper.delete(key: "LoginStatus")
        // Cancel button (default color)
        let cancel = UIAlertAction(title: "cancel", style: .default, handler: nil)
        alert.addAction(cancel)
        // Logout button with red color
        let logout = UIAlertAction(title: "logout", style: .default, handler: { _ in
            let storyboard = UIStoryboard(name: "UserStoryboard", bundle: nil)
            if let pVC = storyboard.instantiateViewController(withIdentifier: "UserLoginViewController") as? UserLoginViewController {
                self.navigationController?.pushViewController(pVC, animated: true)
            }
        })
        logout.setValue(UIColor.red, forKey: "titleTextColor")
        alert.addAction(logout)
        // Present alert
        self.present(alert, animated: true)
    }
    
    func isUserLoggedIn() -> Bool {
        let status = KeychainHelper.get(key: "LoginStatus")
        return status == "true"
    }
    
    func fetchUserProfileImage() -> UIImage? {
        guard let appDelegate = UIApplication.shared.delegate as? AppDelegate else { return nil }
        let context = appDelegate.persistentContainer.viewContext
        // Get the currently logged-in user's email
        guard let currentUserEmail = KeychainHelper.get(key: "currentUserEmail") else { return nil }
        let fetchRequest = NSFetchRequest<NSManagedObject>(entityName: "User_Registration")
        fetchRequest.predicate = NSPredicate(format: "email == %@", currentUserEmail)
        do {
            let users = try context.fetch(fetchRequest)
            if let user = users.first,
               let imageData = user.value(forKey: "profileImage") as? Data {
                return UIImage(data: imageData)
            }
        } catch {
            print("Failed to fetch profile image: \(error)")
        }
        return nil
    }
    
    @objc func showUserProfile() {
        let storyboard = UIStoryboard(name: "UserStoryboard", bundle: nil)
        if let plvc = storyboard.instantiateViewController(withIdentifier: "UserRegistrationViewController") as? UserRegistrationViewController {
            plvc.objRedirect2 = .EditProfile
            self.navigationController?.pushViewController(plvc, animated: true)
        }
    }
    
    @objc func showLoginScreen() {
        let storyboard = UIStoryboard(name: "UserStoryboard", bundle: nil)
        if let vc = storyboard.instantiateViewController(withIdentifier: "UserLoginViewController") as? UserLoginViewController {
            self.navigationController?.pushViewController(vc, animated: true)
        }
    }
}

extension SettingViewController: UITableViewDataSource {
    func numberOfSections(in tableView: UITableView) -> Int {
        arrSectionData.count
    }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        let obj = arrSectionData[section]
        return obj.SectionHeaderarr.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell : SettingTableViewCell = tableView.dequeueReusableCell(withIdentifier: "SettingTableViewCell", for: indexPath) as! SettingTableViewCell
        let section = arrSectionData[indexPath.section]
        let setting = section.SectionHeaderarr[indexPath.row]
        cell.ConfigureCell(product: setting)
        return cell
    }
    
    func tableView(_ tableView: UITableView, viewForHeaderInSection section: Int) -> UIView? {
        let width = tableView.bounds.width
        let view = UIView(frame: CGRect(x: 0, y: 0, width: width, height: 40))
        let padding: CGFloat = 16
        let lblHeaderName = UILabel(frame: CGRect(x: padding, y: 0, width: width - 2 * padding, height: 40))
        lblHeaderName.text = arrSectionData[section].SectionTitle
        lblHeaderName.font = UIFont.systemFont(ofSize: 20, weight: .bold)
        view.addSubview(lblHeaderName)
        return view
    }
    
    func tableView(_ tableView: UITableView, heightForHeaderInSection section: Int) -> CGFloat {
        return 40
    }
}

enum PageType {
    case AboutUs
    case PrivacyPolicy
    case TermsAndConditions
    case ContactUs
    case EditProfile
    case WishList
    case Register
    case ProductList
}

extension UIImage {
    func resize(to size: CGSize) -> UIImage? {
        UIGraphicsBeginImageContextWithOptions(size, false, 0.0)
        self.draw(in: CGRect(origin: .zero, size: size))
        let resized = UIGraphicsGetImageFromCurrentImageContext()
        UIGraphicsEndImageContext()
        return resized
    }
    
    func circleMasked() -> UIImage? {
        let minEdge = min(size.width, size.height)
        let squareSize = CGSize(width: minEdge, height: minEdge)
        let rect = CGRect(origin: .zero, size: squareSize)
        
        UIGraphicsBeginImageContextWithOptions(squareSize, false, scale)
        UIBezierPath(ovalIn: rect).addClip()
        draw(in: rect)
        
        let result = UIGraphicsGetImageFromCurrentImageContext()
        UIGraphicsEndImageContext()
        return result
    }
}



