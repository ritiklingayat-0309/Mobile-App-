//
//  AddCartViewController.swift
//  Mobile-App
//
//  Created by Ritik Lingayat on 17/07/25.
//

import UIKit

class AddCartViewController: UIViewController {
    
    let validCoupons = [
        "WELCOME10", "DISCOUNT20", "FESTIVE50", "OFF40", "SAVE20", "NEWUSER25",
        "SUMMER15", "TRY5", "SHOP75", "BIGSALE30", "EXTRA15",
    ]
    
    @IBOutlet weak var lblEmptycart: UILabel!
    @IBOutlet weak var tblviewCart: UITableView!
    @IBOutlet weak var orderbtn: UIButton!
    @IBOutlet weak var Totaltxt: UILabel!
    @IBOutlet weak var lblSgst: UILabel!
    @IBOutlet weak var lblCgst: UILabel!
    @IBOutlet weak var txtCoupon: UITextField!
    @IBOutlet weak var btnApply: UIButton!
    @IBOutlet weak var stackActualPrice: UIStackView!
    @IBOutlet weak var lblActualPrice: UILabel!
    @IBOutlet weak var stackDiscountPrice: UIStackView!
    @IBOutlet weak var lblDiscountPrice: UILabel!
    @IBOutlet weak var mainStack: UIStackView!
    //for stack
    @IBOutlet weak var cgstStack: UIStackView!
    @IBOutlet weak var sgsStack: UIStackView!
    var isValidCoupon: Bool = false
    var appliedCouponCode: String?
    var totalprice: Double = 0.0
    
    override func viewDidLoad()
    {
        super.viewDidLoad()
        self.title = "Cart"
        
        tblviewCart.register(UINib(nibName: "ProductTableViewCell", bundle: nil),forCellReuseIdentifier:"ProductTableViewCell")
        
        mainStack.isHidden = app.arrCart.isEmpty
        lblEmptycart.isHidden = !app.arrCart.isEmpty
        
        orderbtn.layer.cornerRadius = 8.0
        txtCoupon.setPadding(left: 10, right: 10)
        txtCoupon.design()
        btnApply.layer.cornerRadius = 8.0
        
        mainStack.design()
        stackActualPrice.design()
        stackDiscountPrice.design()
        cgstStack.design()
        sgsStack.design()
        
        calculateTotal()
    }
    
    func calculateTotal()
    {
        totalprice = 0.0
        for item in app.arrCart {
            totalprice +=
            Double(item.intProductQuantity ?? 1) * item.doublePprice
        }
        //for actual price
        lblActualPrice.text = "₹\(String(format: "%.2f", totalprice))"
        //for discount price
        var discountedPrice = totalprice
        
        //checking coupon is valid or not
        if isValidCoupon, let code = appliedCouponCode {
            stackDiscountPrice.isHidden = false
            switch code {
            case "WELCOME10":
                discountedPrice = totalprice * 0.90
            case "DISCOUNT20":
                discountedPrice = totalprice * 0.80
            case "FESTIVE50":
                discountedPrice = totalprice * 0.50
            case "OFF40":
                discountedPrice = totalprice * 0.60
            case "SAVE20":
                discountedPrice = totalprice * 0.80
            case "NEWUSER25":
                discountedPrice = totalprice * 0.75
            case "SUMMER15":
                discountedPrice = totalprice * 0.85
            case "TRY5":
                discountedPrice = totalprice * 0.95
            case "SHOP75":
                discountedPrice = totalprice * 0.25
            case "BIGSALE30":
                discountedPrice = totalprice * 0.70
            case "EXTRA15":
                discountedPrice = totalprice * 0.85
            default:
                discountedPrice = totalprice
            }
            
            let discountAmount = totalprice - discountedPrice
            lblDiscountPrice.text = "₹\(String(format: "%.2f", discountAmount))"
        } else {
            stackDiscountPrice.isHidden = true
        }
        
        let taxAmount = discountedPrice * 0.075
        lblCgst.text = "₹\(String(format: "%.2f", taxAmount))"
        lblSgst.text = "₹\(String(format: "%.2f", taxAmount))"
        
        let finalTotal = discountedPrice + (taxAmount * 2)
        Totaltxt.text = "Total: ₹\(String(format: "%.2f", finalTotal))"
    }
    @IBAction func orderBtnclick(_ sender: Any) {
        let storyboard = UIStoryboard(name: "UserStoryboard", bundle: nil)
        if let secondVC = storyboard.instantiateViewController(
            withIdentifier: "AddressViewController"
        ) as? AddressViewController {
            self.navigationController?.pushViewController(
                secondVC,
                animated: true
            )
        }
    }
    @IBAction func btnApplyClick(_ sender: Any) {
        guard let enteredCode = txtCoupon.text?.uppercased(),
              !enteredCode.isEmpty, validCoupons.contains(enteredCode)
        else {
            showAlert(message: "Please enter a coupon code.")
            
            return
        }
        
        print("enteredcode : ",enteredCode)
        
        
        if !isValidCoupon && validCoupons.contains(enteredCode) {
            isValidCoupon = true
            appliedCouponCode = enteredCode
            btnApply.setTitle("Remove", for: .normal)
            txtCoupon.isUserInteractionEnabled = false
        } else {
            isValidCoupon = false
            appliedCouponCode = nil
            txtCoupon.text = ""
            txtCoupon.isUserInteractionEnabled = true
            btnApply.setTitle("Apply", for: .normal)
        }
        calculateTotal()
    }
    
    func showAlert(message: String) {
        let alert = UIAlertController(
            title: "Coupon",
            message: message,
            preferredStyle: .alert
        )
        alert.addAction(UIAlertAction(title: "OK", style: .default))
        present(alert, animated: true)
    }
}
