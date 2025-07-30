//
//  SettingViewController.swift
//  StructureSearchProductUsingtableView
//
//  Created by Ritik Lingayat on 11/07/25.
//

import UIKit

class SettingViewController: UIViewController {
    @IBOutlet weak var settingtblview: UITableView!
    var arrSetting : [Setting] = Setting.addData()
    var arrSectionData : [SectionHeader] = []
    var productList:[Product] = []
    
    override func viewDidLoad() {
        super.viewDidLoad()
        self.title = "Settings"
        self.navigationItem.hidesBackButton = false
        self.navigationController?.navigationBar.isHidden = false
        UITableView.appearance().sectionHeaderTopPadding = 0
        
        arrSectionData.append(SectionHeader(SectionTitle: "User", SectionHeaderarr: arrSetting.filter {$0.strSettingType == .User}))
        arrSectionData.append(SectionHeader(SectionTitle: "Contact Us", SectionHeaderarr: arrSetting.filter {$0.strSettingType == .ContactUs}))
        arrSectionData.append(SectionHeader(SectionTitle: "Log Out", SectionHeaderarr: arrSetting.filter {$0.strSettingType == .logout}))
    
        settingtblview.register(UINib(nibName: "SettingTableViewCell", bundle: nil), forCellReuseIdentifier: "SettingTableViewCell")
    }
}



