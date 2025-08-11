//
//  ViewController.swift
//  IceCream
//
//  Created by Giri on 2/3/25.
//

import UIKit
import DeepLinking

class CollectionListVC: BaseViewController {
    
    @IBOutlet weak var listTable:UITableView!
    @IBOutlet weak var titlelb:UILabel!
    @IBOutlet weak var checkoutPrice:UILabel!
    var collectionList = [CollectionList]()
    var collectionListBase = [CollectionList]()
    @IBOutlet weak var chechoutHeightContrain: NSLayoutConstraint!
    @IBOutlet weak var checkoutView: UIView!
    @IBOutlet weak var clearButton:UIButton!
    
   // let readerInstance = Wrapper()
    var tranType: TransType = .SALE
    var tpn: String?
    let activityIndicator = UIActivityIndicatorView(style: .large)
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        clearButton.isHidden = true
        checkoutView.clipsToBounds = true
        checkoutView.layer.cornerRadius = 15
        checkoutView.layer.borderColor = UIColor(red: 203/255, green: 195/255, blue: 227/255, alpha: 1).cgColor
        checkoutView.layer.borderWidth = 0.5
        
        checkoutView.layer.maskedCorners = [.layerMaxXMinYCorner, .layerMinXMinYCorner]
        collectionList = [CollectionList(collectionName: "Mint Chocolate Chip", collectionImage: "Item1", collectionCount: 0,price: 17.25),
                          CollectionList(collectionName: "Cookies and Cream", collectionImage: "Item2", collectionCount: 0,price: 20),
                          CollectionList(collectionName: "Strawberry Swirl", collectionImage: "Item3", collectionCount: 0,price: 30),
                          CollectionList(collectionName: "Rocky Road", collectionImage: "Item4", collectionCount: 0,price: 50),
                          CollectionList(collectionName: "Salted Caramel", collectionImage: "Item5", collectionCount: 0,price: 10),
                          CollectionList(collectionName: "Butter Pecan", collectionImage: "Item6", collectionCount: 0,price: 20),
        ]
        collectionListBase = collectionList
        tranType = .SALE
        cellRegister()
        
    }
    
    override func viewWillAppear(_ animated: Bool) {
        self.tranType = txnType
        chechoutHeightContrain.constant = 0
        clearData()
        setTitlelb()
        
        // Set up the activity indicator
                activityIndicator.center = self.view.center
                activityIndicator.color = UIColor.black
                activityIndicator.hidesWhenStopped = true
                
                // Add the activity indicator to the view
                self.view.addSubview(activityIndicator)
    }
    // Call this function to start the loader
        func startLoading() {
            activityIndicator.startAnimating()
            self.view.isUserInteractionEnabled = false // Optionally disable user interaction while loading
        }
        
        // Call this function to stop the loader
        func stopLoading() {
            activityIndicator.stopAnimating()
            self.view.isUserInteractionEnabled = true // Re-enable user interaction after loading
        }
    
    func setTitlelb(){
        
        if titlename == "" || titlename == nil{
            titlelb.text = "Sale"
        }else{
            titlelb.text = titlename
        }
    }
    
    @IBAction func closeAc(_ sender: Any) {
        clearData()
    }
    
    func clearData() {
        collectionList = collectionListBase
        listTable.reloadData()
        showBottomView()
    }
    
    @IBAction func checkOutAc(_ sender: Any) {
        let totalAmount = collectionList.map({($0.price ?? 0) * Double($0.collectionCount ?? 0)}).reduce(0, +)
        let AMT = calculateAmountto100_String(totalAmount.dollarString) ?? ""
        let TAMT = String(format: "%.2f", totalAmount)
        if isSelectedCollection(){
            proceedOrder(amount: TAMT, AMT: AMT)
        }else{
            showAlert(title: "Alert", msg: "Enter Amount")
        }
    }
    
    func proceedOrder(amount: String, AMT: String){
        //if getisRegistered(){
            print("Total Amount:\(amount),  Int Amout: \(AMT)")
            checkSaleType(amount: amount)
//        }else {
//            showAlert(title: "Alert", msg: "Please register and process the transaction.")
//        }
    }
    
    func checkSaleType(amount: String) {
        
        guard let ticketVC =  UIStoryboard(name: "Main", bundle: nil).instantiateViewController(withIdentifier: "TicketViewController") as? TicketViewController else { return }
        ticketVC.amt = amount
        let navigationController = UINavigationController(rootViewController: ticketVC)
        navigationController.navigationBar.isHidden = true
        self.navigationController?.pushViewController(ticketVC, animated: true)
       
    }
    
}

//MARK: ITap Delegates
@available(iOS 15.4, *)
extension CollectionListVC {
//    : DLProtocolV2
//    func didReceiveV2Response(success: URL?) {
//        print("didReceiveV2Response")
//        if UIApplication.shared.canOpenURL(success!) {
//            UIApplication.shared.open(success!, options: [:]) { result in
//                print(">>>Bool",result)
//            }
//        } else {
//            showAlert(alertMessage: "App Not Installed in the Device!")
//        }
//    }
//    
//    func didReceiveRespV2Error(err: String?) {
//        print("didReceiveRespV2Error")
//    }
    
    func showAlert(alertMessage: String?) {
        let alert = UIAlertController(title: "IceCream App", message: alertMessage, preferredStyle: UIAlertController.Style.alert)
        // Create the actions
        let okAction = UIAlertAction(title: "Proceed", style: UIAlertAction.Style.default) {
            UIAlertAction in
            //Sucess
            if let url = URL(string: "https://apps.apple.com/us/app/iposgo/id6444673674") {
                UIApplication.shared.open(url)
            }
        }
        alert.addAction(okAction)
        // show the alert
        self.present(alert, animated: true, completion: nil)
    }
    
}

