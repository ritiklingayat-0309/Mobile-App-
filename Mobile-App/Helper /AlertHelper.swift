//
//  AlertHelper.swift
//  StructureSearchProductUsingtableView
//
//  Created by Ritik Lingayat on 16/07/25.
//

import Foundation
import UIKit
import Foundation
import UIKit

//common alert 
extension UIAlertController {
    class func showAlert(title: String, message: String, viewController: UIViewController) {
        let alert = UIAlertController(title: title, message: message, preferredStyle: .alert)
        
        alert.addAction(UIAlertAction(title: "Ok", style: .default, handler: {_ in
            
        }))
        
        viewController.present(alert, animated: true)
    }
}

//For Padding
extension UITextField {
    func setPadding(left: CGFloat = 0, right: CGFloat = 0) {
        if left > 0 {
            let paddingView = UIView(frame: CGRect(x: 0, y: 0, width: left, height: self.frame.height))
            self.leftView = paddingView
            self.leftViewMode = .always
        }
        if right > 0 {
            let paddingView = UIView(frame: CGRect(x: 0, y: 0, width: right, height: self.frame.height))
            self.rightView = paddingView
            self.rightViewMode = .always
        }
    }
}

//for border and bordercolor
extension UIView {
    func design() {
        self.layer.borderWidth = 1.0
        self.layer.borderColor = UIColor.systemBlue.cgColor
        self.layer.cornerRadius = 8.0
        self.clipsToBounds = true
    }
}

