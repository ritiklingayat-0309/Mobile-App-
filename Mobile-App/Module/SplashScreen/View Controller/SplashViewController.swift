//
//  SplashViewController.swift
//  StructureSearchProductUsingtableView
//
//  Created by Ritik Lingayat on 10/07/25.
//

import UIKit

class SplashViewController: UIViewController {
    
    override func viewDidLoad() {
        super.viewDidLoad()
        self.title = "Splash"
        self.navigationItem.hidesBackButton = true
        self.navigationController?.navigationBar.isHidden = true
    }
    
    override func viewDidAppear(_ animated: Bool) {
        sleep(3)
        //if use userDefaults
        //if UserDefaults.standard.value(forKey: "LoginStatus") as? Bool == true
        if KeychainHelper.get(key: "LoginStatus") == "true" {
            let storyboard = UIStoryboard(name: "ProductStorybord", bundle: nil)
            if let secondVc = storyboard.instantiateViewController(withIdentifier: "ProductViewController") as?ProductViewController {
                self.navigationController?.pushViewController(secondVc, animated: true)
            }
        }
        else {
            let storyboard = UIStoryboard(name: "UserStoryboard", bundle: nil)
            if let secondVc = storyboard.instantiateViewController(withIdentifier: "UserLoginViewController") as?UserLoginViewController {
                self.navigationController?.pushViewController(secondVc, animated: true)
            }
        }
    }
}
