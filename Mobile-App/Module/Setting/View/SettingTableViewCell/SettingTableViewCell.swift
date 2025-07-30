//
//  SettingTableViewCell.swift
//  StructureSearchProductUsingtableView
//
//  Created by Ritik Lingayat on 11/07/25.
//

import UIKit

class SettingTableViewCell: UITableViewCell {
    @IBOutlet weak var uiSwitch: UISwitch!
    @IBOutlet weak var imgview: UIImageView!
    @IBOutlet weak var settTitl: UILabel!
    
    override func awakeFromNib() {
        super.awakeFromNib()
    }
    
    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)
        
    }

    func ConfigureCell(product: Setting) {
        settTitl.text = product.strSettingtitle
        imgview.image = UIImage(systemName: product.strImage)
        uiSwitch.isHidden = product.intsTag != 8
    }
    
    @IBAction func switchOnOF(_ sender: Any) {
        print(uiSwitch.isOn ? "On" : "Off")
    }
}
