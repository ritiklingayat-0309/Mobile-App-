//
//  AboutViewController.swift
//  StructureSearchProductUsingtableView
//
//  Created by Ritik Lingayat on 11/07/25.
//

import UIKit

class AboutViewController: UIViewController {
    
    var objPageType: PageType = .AboutUs
    
    override func viewDidLoad() {
        super.viewDidLoad()
        if objPageType == .AboutUs {
            self.title = "About Us"
        }
        else if objPageType == .PrivacyPolicy {
            self.title = "Privacy Policy"
        }
        else if objPageType == .TermsAndConditions {
            self.title = "Terms and Conditions"
        }
        self.navigationItem.hidesBackButton = false
        self.navigationController?.navigationBar.isHidden = false
    }
}
