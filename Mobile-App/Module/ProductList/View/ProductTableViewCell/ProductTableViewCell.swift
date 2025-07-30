//
//  ProductTableViewCell.swift
//  StructureSearchProductUsingtableView
//
//  Created by Ritik Lingayat on 10/07/25.
//

import UIKit

class ProductTableViewCell: UITableViewCell {
    @IBOutlet weak var btnDeleteProduct: UIButton!
    @IBOutlet weak var imageview: UIImageView!
    @IBOutlet weak var productNamelbl: UILabel!
    @IBOutlet weak var pcatagory: UILabel!
    @IBOutlet weak var addtocartbtn: UIButton!
    @IBOutlet weak var pprice: UILabel!
    @IBOutlet weak var pdescription: UILabel!
    @IBOutlet weak var likebtn: UIButton!
    @IBOutlet weak var Qtytxt: UILabel!
    @IBOutlet weak var stepper: UIStepper!
    var btnDeleteWishlistClick: (() -> Void)?
    //for update badge of add tocart icon
    var onAddToCart: (() -> Void)?
    var showAlert: (() -> Void)?
    var onUpdate: (() -> Void)?
    //check if like button is click or not
    var objFavourite:Product?
    var deletedata:( () -> Void)?

    override func awakeFromNib() {
        super.awakeFromNib()
        self.selectionStyle = .none
        addtocartbtn.layer.cornerRadius = 8
        likebtn.setImage(UIImage(systemName: "heart"), for: .normal)
        // Initialization code
    }
    
    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)
        //use for change style when button is click
        
        addtocartbtn.backgroundColor = selected ? UIColor.blue : UIColor.systemBlue
    }
    
    //this is used for product cell config
    func configureCell(product: Product){
        self.imageview.image = UIImage(named: product.strPimageName)
        self.productNamelbl.text = product.strName
        self.pprice.text = "\(product.doublePprice)"
        self.pcatagory.text = product.strPcategory
        self.pdescription.text = product.strPdescription
        self.Qtytxt.text = "QTY : \(product.intProductQuantity ?? 1)"
        let imageName = product.objAddFavorite ?? false ? "heart.fill" : "heart"
        likebtn.setImage(UIImage(systemName: imageName), for: .normal)
        self.stepper.value = Double(product.intProductQuantity ?? 1)
    }
    
    //this is used add to cart cell config
    func configureCellForCart(product: Product){
        self.imageview.image = UIImage(named: product.strPimageName)
        self.productNamelbl.text = product.strName
        self.pprice.text = "\(product.doublePprice)"
        self.pcatagory.text = product.strPcategory
        self.pdescription.text = product.strPdescription
        self.Qtytxt.text = "QTY : \(product.intProductQuantity ?? 1)"
        let imageName = product.objAddFavorite ?? false ? "heart.fill" : "heart"
        likebtn.setImage(UIImage(systemName: imageName), for: .normal)
        addtocartbtn.isHidden = true
        likebtn.isHidden = true
        pdescription.isHidden = true
        self.stepper.value = Double(product.intProductQuantity ?? 1)
    }
    
    //touch up method
    @IBAction func likebtnClick(_ sender: UIButton) {
        objFavourite?.objAddFavorite = !(objFavourite?.objAddFavorite ?? false)
        self.setImage()
        if let index = app.arrWishlist.firstIndex(where: {$0.id == objFavourite?.id}){
            app.arrWishlist.remove(at: index)
        }
        else {
            app.arrWishlist.append(objFavourite!)
            
        }
        btnDeleteWishlistClick?()
    }
    
    //set Image
    func setImage() {
        let imageName = (objFavourite?.objAddFavorite ?? false) ? "heart.fill" : "heart"
        likebtn.setImage(UIImage(systemName: imageName), for: .normal)
    }
    
    @IBAction func stepperbtnClick(_ sender: Any) {
        print(stepper.value)
        //objFav is product type it set the product quntity by stepper value
        objFavourite?.intProductQuantity = Int(stepper.value)
        //and update it in qtytxt
        Qtytxt.text = "QTY : \(objFavourite?.intProductQuantity ?? 1)"
        onAddToCart?()
    }
    
    @IBAction func deleteBtnClick(_ sender: UIButton) {
        print("delete")
        deletedata?()
    }
    
    @IBAction func addToCartClick(_ sender: Any) {
        if let obj = objFavourite {
            checkProduct(objProductToAdd: obj)
        }
        onUpdate?()
        showAlert?()
        print(cartItemCount)
    }
}

func checkProduct(objProductToAdd : Product)
{
    var isItemAlreadyAdded : Bool = false
    for item in app.arrCart {
        if item.id == objProductToAdd.id {
            item.intProductQuantity = (item.intProductQuantity ?? 1 ) + (objProductToAdd.intProductQuantity ?? 1)
            isItemAlreadyAdded = true
            
        }
    }
    if !isItemAlreadyAdded {
        let objProduct = Product(id:objProductToAdd.id , strName: objProductToAdd.strName, doublePprice:objProductToAdd.doublePprice,  strPcategory: objProductToAdd.strPcategory, strPdescription: objProductToAdd.strPdescription, strPimageName: objProductToAdd.strPimageName, subDescription: objProductToAdd.subDescription, arrImageNames: objProductToAdd.arrImageNames, objProductCatgory: objProductToAdd.objProductCatgory)
        objProduct.intProductQuantity = objProductToAdd.intProductQuantity
        app.arrCart.append(objProduct)
    }
  
}








