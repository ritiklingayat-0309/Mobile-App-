//
//  UserRegistrationViewController + UITextFiledDelegate.swift
//  StructureSearchProductUsingtableView
//
//  Created by Ritik Lingayat on 10/07/25.
//

import Foundation
import UIKit


extension UserRegistrationViewController : UITextFieldDelegate {
    func textFieldShouldReturn(_ textField: UITextField) -> Bool {
        if textField == userNametxt {
            //for Move to the next textfield
            userNametxt.resignFirstResponder()
            userMailtxt.becomeFirstResponder()
        }
        if textField == userMailtxt {
            userMailtxt.resignFirstResponder()
            userPassTxt.becomeFirstResponder()
        }
        if textField == userPassTxt
        {
            userPassTxt.resignFirstResponder()
            userConfimPasstxt.becomeFirstResponder()
        }
        if textField == userConfimPasstxt
        {
            userConfimPasstxt.resignFirstResponder()
            registrationbtn.becomeFirstResponder()
        }
        return true
    }
}

extension UserRegistrationViewController : UIImagePickerControllerDelegate, UINavigationControllerDelegate{
    
    func imagePickerController(_ picker: UIImagePickerController, didFinishPickingMediaWithInfo info: [UIImagePickerController.InfoKey : Any]) {
        imgView.image = info[UIImagePickerController.InfoKey.editedImage] as? UIImage
        dismiss(animated: true)
    }

    
}
