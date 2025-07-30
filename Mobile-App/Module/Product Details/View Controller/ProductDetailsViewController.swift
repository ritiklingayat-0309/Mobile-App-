//
//  ProductDetailsViewController.swift
//  StructureSearchProductUsingtableView
//
//  Created by Ritik Lingayat on 15/07/25.
//

import UIKit

class ProductDetailsViewController: UIViewController {
    
    
    @IBOutlet weak var segmentCoutn: UISegmentedControl!
    @IBOutlet weak var colView: UICollectionView!
    @IBOutlet weak var containview: UIView!
    @IBOutlet weak var pcattxt: UILabel!
    @IBOutlet weak var prodctNametxt: UILabel!
    @IBOutlet weak var prodctpricetxt: UILabel!
    @IBOutlet weak var addtocartbtn: UIButton!
    @IBOutlet weak var productdesctxt: UILabel!
    @IBOutlet weak var productdesctxt2: UILabel!
    @IBOutlet weak var activityIndictor: UIActivityIndicatorView!
    @IBOutlet weak var Qtylbl: UILabel!
    @IBOutlet weak var steper: UIStepper!
    @IBOutlet weak var tableView: UITableView!
    var arrImage : [String] = []
    var product : Product?
    var arrReview = ReviewModel.generateDummyReviews()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        segmentCoutn.setTitleTextAttributes([.foregroundColor: UIColor.white], for : .selected)
        tableView.rowHeight = UITableView.automaticDimension
        tableView.estimatedRowHeight = 100
        containview.isHidden = true
        tableView.isHidden = true
        colView.register(UINib(nibName: "DetailCollectionViewCell", bundle: nil), forCellWithReuseIdentifier: "DetailCollectionViewCell")
        tableView.register(UINib(nibName: "ReviewTableViewCell", bundle: nil), forCellReuseIdentifier: "ReviewTableViewCell")
        self.title = product?.strName
        addtocartbtn.layer.cornerRadius = 8
        self.navigationItem.hidesBackButton = false
        self.navigationController?.navigationBar.isHidden = false
        
        //containview.isHidden = true
        activityIndictor.isHidden = false
        activityIndictor.startAnimating()
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 2.0) {
            self.activityIndictor.stopAnimating()
            self.activityIndictor.isHidden = true
            
            if self.segmentCoutn.selectedSegmentIndex == 0 {
                self.containview.isHidden = false
            } else {
                self.tableView.isHidden = false
            }
        }
 
        self.pcattxt.text = "Category: \(product?.strPcategory ?? "")"
        self.prodctpricetxt.text = "Price: ₹\(product?.doublePprice ?? 0)"
        self.productdesctxt.text = product?.strPdescription
        self.prodctNametxt.text = product?.strName
        self.product?.intProductQuantity = product?.intProductQuantity ?? 1
        self.productdesctxt2.text = product?.subDescription
        self.Qtylbl.text = "QTY :\(product?.intProductQuantity ?? 1)"
        arrImage = product?.arrImageNames ?? []
        colView.reloadData()
    }

    @IBAction func segmentValueChanged(_ sender: UISegmentedControl) {
        if sender.selectedSegmentIndex == 0 {
            containview.isHidden = false
            tableView.isHidden = true
        }
        if sender.selectedSegmentIndex == 1 {
            tableView.isHidden = false
            containview.isHidden = true
        }
    }
    
    @IBAction func steperIsClick(_ sender: Any) {
        print(steper.value)
        product?.intProductQuantity = Int(steper.value)
        Qtylbl.text = "QTY : \(product?.intProductQuantity ?? 1)"
    }
    
    @IBAction func btnAddTocartClick(_ sender: Any) {
        UIAlertController.showAlert(title: "Success", message: "Added to cart", viewController: self)
        if let obj = product {
            checkProduct(objProductToAdd: obj)
        }
    }
}
