//
//  AddressModel.swift
//  Mobile-App
//
//  Created by Ritik Lingayat on 17/07/25.
//

import Foundation
import UIKit

class Address : NSObject
{
    var strFirstName: String?
    var strLastName: String?
    var strEmail: String?
    var strDOB : Int?
    var strState: String?
    var strCity: String?
    var strAddress1 : String?
    var strAddress2 : String?
    var strPinCode : Int?
    var strMobile : String?
    
    init(strFirstName: String? = nil, strLastName: String? = nil, strEmail: String? = nil, strDOB: Int? = nil, strState: String? = nil, strCity: String? = nil, strAddress1: String? = nil, strAddress2: String? = nil, strPinCode: Int? = nil, strMobile : String? = nil) {
        self.strFirstName = strFirstName
        self.strLastName = strLastName
        self.strEmail = strEmail
        self.strDOB = strDOB
        self.strState = strState
        self.strCity = strCity
        self.strAddress1 = strAddress1
        self.strAddress2 = strAddress2
        self.strPinCode = strPinCode
        self.strMobile = strMobile
    }
}
