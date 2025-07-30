//
//  product Collection + Delegate + Datasource.swift
//  Mobile-App
//
//  Created by Ritik Lingayat on 19/07/25.
//

import Foundation

import UIKit

extension ProductViewController : UICollectionViewDelegate, UICollectionViewDataSource, UICollectionViewDelegateFlowLayout {
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return ProductCategory.allCases.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = colView.dequeueReusableCell(withReuseIdentifier: "ProductCollectionViewCell", for: indexPath) as! ProductCollectionViewCell
        cell.catTitleLbl.text = ProductCategory.allCases[indexPath.item].rawValue
        cell.backgroundColor = indexSelectedCategory == indexPath.item ? UIColor.systemBlue : UIColor.clear
        cell.catTitleLbl.textColor = indexSelectedCategory == indexPath.item ? .white : .black
        cell.layer.cornerRadius = 8
        return cell
    }
    
    //it is used to set width height of each cell in collection view
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        return CGSizeMake(130, 50)
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        print("clijdljfldjfl")
        indexSelectedCategory = indexPath.item
        if ProductCategory.allCases[indexPath.item] == .all {
            filterarrList = arrProductList
        }
        else {
            filterarrList = arrProductList.filter { $0.objProductCatgory == ProductCategory.allCases[indexPath.item].rawValue}
        }
        tblview.reloadData()
        colView.reloadData()
    }
}
