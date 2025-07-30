//
//  ViewController.swift
//  StructureSearchProductUsingtableView
//
//  Created by Ritik Lingayat on 09/07/25.
//

import UIKit
// for cartbtn click to increase count
var cartItemCount: Int = 0

class ProductViewController: UIViewController {
    @IBOutlet weak var searchtxtfile: UITextField!
    @IBOutlet weak var colView: UICollectionView!
    @IBOutlet weak var lblEmptyWishlist: UILabel!
    @IBOutlet weak var tblview: UITableView!
    @IBOutlet weak var heightOfCollectionView: NSLayoutConstraint!
    var intIndexSelectedCategory: Int = 0
    var objRedirect : PageType = .ProductList
    var arrProductList:[Product] = []
    var filterarrList:[Product] = []
    var arrCategoryList:[CategoryModel] = []
    var indexSelectedCategory : Int = 0
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        //     for json arrCategoryList = Product.loadcategoryFromjsonFile()
        //for seeting symbol in product page
        let btnSetting = UIButton(frame: CGRect(x: 0, y: 0, width: 30, height: 30))
        btnSetting.setBackgroundImage(UIImage(systemName: "gear"), for: .normal)
        btnSetting.addTarget(self, action: #selector(btnSettingAction), for: .touchUpInside)
        
        //for add to cart list
        let btnCart = UIButton(frame: CGRect(x: 10, y: 0, width: 30, height: 30))
        btnCart.setBackgroundImage(UIImage(systemName: "cart"), for: .normal)
        btnCart.addTarget(self, action: #selector(btnCartAction), for: .touchUpInside)
        searchtxtfile.design()
        
        // Add badge for add to cart icon showing count
        let badgeLabel = UILabel()
        badgeLabel.tag = 1001 // for later access
        badgeLabel.text = "0"
        badgeLabel.textColor = .white
        badgeLabel.backgroundColor = .systemRed
        badgeLabel.font = .systemFont(ofSize: 12)
        badgeLabel.textAlignment = .center
        badgeLabel.layer.cornerRadius = 10
        badgeLabel.clipsToBounds = true
        badgeLabel.frame = CGRect(x: 18, y: -5, width: 20, height: 20)
        //added in subview for showing
        btnCart.addSubview(badgeLabel)
        
        if objRedirect == .WishList {
            self.title = "Wishlist"
            heightOfCollectionView.constant = 0
            if filterarrList.count == 0 {
                lblEmptyWishlist.isHidden = false
            } else {
                lblEmptyWishlist.isHidden = true
            }
        }
        else {
            self.title = "Product List"
        
                    APICalls.getData(from: "https://mocki.io/v1/fc56ef16-0f56-43d2-a5ae-6711b23b7d0d") { [weak self] (products: [Product]) in
                        guard let self = self else { return }
                        DispatchQueue.main.async {
                            self.arrProductList = products
                            self.filterarrList = products
                            if let dict = Product.convertToArrayOfDictionaries(products) {
                                UserDefaults.standard.set(dict, forKey: "ProductList")
                                UserDefaults.standard.synchronize()
                            }
                            self.updateWishlistData()
                            self.tblview.reloadData()
                        }
                    }
       
                   APICalls.getData(from: "https://mocki.io/v1/b4e1cf83-b55e-417d-8d65-478f97c37450") { [weak self] (categories: [CategoryModel]) in
                       guard let self = self else { return }
                       DispatchQueue.main.async {
                           self.arrCategoryList = categories
                           if let dictArray = try? JSONEncoder().encode(categories) {
                               UserDefaults.standard.set(dictArray, forKey: "CategoryList")
                               UserDefaults.standard.synchronize()
                           }
                           self.colView.reloadData()
                       }
                   }
         
            
            lblEmptyWishlist.isHidden = true
            self.navigationItem.hidesBackButton = true
            self.navigationController?.navigationBar.isHidden = false
            self.navigationItem.rightBarButtonItems =  [UIBarButtonItem(customView: btnSetting),UIBarButtonItem(customView: btnCart)]
            updateWishlistData()
            tblview.reloadData()
        }
   
        tblview.delegate = self
        tblview.dataSource = self
        tblview.register(UINib(nibName: "ProductTableViewCell", bundle: nil), forCellReuseIdentifier: "ProductTableViewCell")
        colView.register(UINib(nibName: "ProductCollectionViewCell", bundle: nil), forCellWithReuseIdentifier: "ProductCollectionViewCell")
        
        searchtxtfile.setPadding(left: 10, right: 10)
    }
    
    func updateWishlistData() {
        for item in arrProductList {
            if app.arrWishlist.firstIndex(where:{ $0.id == item.id}) != nil {
                item.objAddFavorite = true
            }
            else {
                item.objAddFavorite = false
            }
        }
    }

    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        if objRedirect == .WishList {
            colView.isHidden = true
            updateWishlistData()
            tblview.reloadData()
        }
        updateWishlistData()
        tblview.reloadData()
        updateCartBadge()
    }
    
    @objc func btnSettingAction() {
        let storyboard = UIStoryboard(name: "SettingStoryboard", bundle: nil)
        if let pVC = storyboard.instantiateViewController(withIdentifier: "SettingViewController") as? SettingViewController {
            pVC.productList = self.arrProductList
            self.navigationController?.pushViewController(pVC, animated: true)
        }
    }
    
    @objc func btnCartAction() {
        let storyboard = UIStoryboard(name: "ProductStorybord", bundle: nil)
        if let pVC = storyboard.instantiateViewController(withIdentifier: "AddCartViewController") as? AddCartViewController {
            self.navigationController?.pushViewController(pVC, animated: true)
        }
    }
    
    //update the badge whenerver user clike
    func updateCartBadge() {
        var totalQuantity = 0
        var totalAmount: Double = 0
        
        for item in app.arrCart {
            totalQuantity += item.intProductQuantity ?? 1
            totalAmount += Double(item.intProductQuantity ?? 1) * Double(item.doublePprice)
        }
        // Update quantity badge on cart button
        if let btnCart = self.navigationItem.rightBarButtonItems?.last?.customView as? UIButton,
           let lblQuantity = btnCart.viewWithTag(1001) as? UILabel {
            lblQuantity.text = "\(totalQuantity)"
            lblQuantity.isHidden = totalQuantity == 0
        }
    }

    
    
    
}



