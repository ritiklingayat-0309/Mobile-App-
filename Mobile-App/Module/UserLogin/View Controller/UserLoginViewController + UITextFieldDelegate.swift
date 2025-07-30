//
//  UserLoginViewController + UITextFieldDelegate.swift
//  StructureSearchProductUsingtableView
//
//  Created by Ritik Lingayat on 10/07/25.
//

import Foundation

import UIKit
extension UserLoginViewController: UITextFieldDelegate {
    
    //this is for cursor change in next text filed
    func textFieldShouldReturn(_ textField: UITextField) -> Bool {
        if textField == emailtxt && textField.returnKeyType == .next {
            emailtxt.resignFirstResponder()
            passtxt.becomeFirstResponder()
        }
        else {
            passtxt.resignFirstResponder()
        }
        return true
    }
}




