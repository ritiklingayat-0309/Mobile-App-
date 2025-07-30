//
//  SettingModel.swift
//  StructureSearchProductUsingtableView
//
//  Created by Ritik Lingayat on 11/07/25.
//

import Foundation

class Setting : NSObject {
    var strSettingtitle : String
    var intsTag : Int
    var strImage : String = ""
    var strSettingType : SectionHeaderType = .User
    
    init(strSettingtitle: String, intsTag: Int, strImage: String, strSettingType : SectionHeaderType = .User) {
        self.strSettingtitle = strSettingtitle
        self.intsTag = intsTag
        self.strImage = strImage
        self.strSettingType = strSettingType
    }
    
    class func addData() -> [Setting] {
        return [
            Setting(strSettingtitle: "Push Notification", intsTag: 8, strImage: "bell"),
            Setting(strSettingtitle: "About Us", intsTag: 0, strImage: "info.circle",strSettingType: .ContactUs),
            Setting(strSettingtitle: "Privacy Policy", intsTag: 1, strImage: "lock.shield",strSettingType: .ContactUs),
            Setting(strSettingtitle: "Terms & Conditions", intsTag: 2, strImage: "doc.plaintext",strSettingType: .ContactUs),
            Setting(strSettingtitle: "Contact Us", intsTag: 3, strImage: "phone",strSettingType: .ContactUs),
            Setting(strSettingtitle: "WishList", intsTag: 4, strImage: "heart"),
            Setting(strSettingtitle: "Edit Profile", intsTag: 5, strImage: "person.crop.circle"),
            Setting(strSettingtitle: "Log Out", intsTag: 6, strImage: "arrow.backward.circle" , strSettingType: .logout)
        ]
    }
}

enum SectionHeaderType
{
    case User
    case ContactUs
    case logout
}

class SectionHeader : NSObject {
    var SectionTitle : String = ""
    var SectionHeaderarr : [Setting] = []
    
    init(SectionTitle: String, SectionHeaderarr: [Setting]) {
        self.SectionTitle = SectionTitle
        self.SectionHeaderarr = SectionHeaderarr
    }
}

