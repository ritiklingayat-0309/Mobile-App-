//
//  ProductMode.swift
//  StructureSearchProductUsingtableView
//
//  Created by Ritik Lingayat on 09/07/25.
//

import Foundation

class Product: Codable {
    
    var id: Int
    var strName: String
    var doublePprice: Double
    var strPcategory: String
    var strPdescription: String
    var strPimageName: String
    var subDescription: String
    var intProductQuantity: Int? = 1
    var objProductCatgory: String = ""
    var arrImageNames: [String] = []
    var objAddFavorite: Bool? = false
    var categoryId: Int = 0
    
    init(id: Int, strName: String, doublePprice: Double, strPcategory: String, strPdescription: String, strPimageName: String, subDescription: String, arrImageNames: [String],objProductCatgory : String) {
        self.id = id
        self.strName = strName
        self.doublePprice = doublePprice
        self.strPcategory = strPcategory
        self.strPdescription = strPdescription
        self.strPimageName = strPimageName
        self.subDescription = subDescription
        self.arrImageNames = arrImageNames
        self.objProductCatgory = objProductCatgory
    }
    
    //used fro json dada to object Decoding
    class func loadProductFromjsonFile() -> [Product] {
        guard let filePath = Bundle.main.url(forResource: "products", withExtension:"json") else {
            print("Product json file not found")
            return []
        }
        do {
            let data = try Data(contentsOf: filePath)
            let arrProduct = try JSONDecoder().decode([Product].self, from: data)
            print(arrProduct)
            return arrProduct
        }
        catch {
            print("product : ",error.localizedDescription)
        }
        return []
    }
    
    //same but it load category json file
    class func loadcategoryFromjsonFile() -> [CategoryModel] {
        guard let filePath = Bundle.main.url(forResource: "product_categories", withExtension:"json") else {
            print("Product json file not found")
            return []
        }
        do {
            let data = try Data(contentsOf: filePath)
            let arrProduct = try JSONDecoder().decode([CategoryModel].self, from: data)
            print(arrProduct)
            return arrProduct
        }
        catch {
            print("category : ",error.localizedDescription)
        }
        return []
    }
 
    //it it used for convert object dic (used Encoder)
    class func convertToArrayOfDictionaries<T: Encodable>(_ objects: [T]) -> [[String: Any]]? {
        do {
            let data = try JSONEncoder().encode(objects)
            let array = try JSONSerialization.jsonObject(with: data, options: []) as? [[String: Any]]
            return array
        } catch {
            print("Error converting array to dictionary array: \(error)")
            return nil
        }
    }
    
    func showCategoryPriceDescription() -> String {
        return "Category: \(strPcategory)\nPrice: \(doublePprice)\nDescription: \(strPdescription)"
    }
    
}

//for category of product
class CategoryModel : Codable
{
    var categoryId : Int = 0
    var categoryDisplayName : String = ""
    var categoryName : String = ""
    
}

enum ProductCategory: String, CaseIterable {
    case all = "All"
    case iphone12 = "iphone12"
    case iphone13 = "iphone13"
    case iphone14 = "iphone14"
    case iphone15 = "iphone15"
    case iphone16 = "iphone16"
}
