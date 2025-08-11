//
//  TicketViewController.swift
//  IceCream
//
//  Created by Giri on 2/6/25.
//

import UIKit
import DeepLinking



class TicketViewController: BaseViewController {
    
    @IBOutlet weak var voidTicketBut: UIButton!
    @IBOutlet weak var titlelb:UILabel!
    @IBOutlet weak var rrnTxtFld: UITextField!
    @IBOutlet weak var tip: UITextField!
    @IBOutlet weak var amtTxtFld: UITextField!
    @IBOutlet weak var feeTxtField: UITextField!
    @IBOutlet weak var SAS_Label: UILabel!
    @IBOutlet weak var STS_Label: UILabel!
    @IBOutlet weak var SBS_Label: UILabel!
    @IBOutlet weak var SAS_SegCtrl: UISegmentedControl!
    @IBOutlet weak var STS_SegCtrl: UISegmentedControl!
    @IBOutlet weak var SBS_SegCtrl: UISegmentedControl!
    var amt: String?
    var segementCtrl_SAS_Value: Bool = true
    var segementCtrl_STS_Value: Bool = true
    var segementCtrl_SBS_Value: Bool = true
    var tranType : TransType?
    //let readerInstance = Wrapper()
    let activityIndicator = UIActivityIndicatorView(style: .large)
    
    override func viewDidLoad() {
        super.viewDidLoad()
        amtTxtFld.delegate = self
        tip.delegate = self
        rrnTxtFld.delegate = self
        feeTxtField.delegate = self
    
        amtTxtFld.keyboardType = .numberPad
        tip.keyboardType = .numberPad
        rrnTxtFld.keyboardType = .numberPad
        feeTxtField.keyboardType = .numberPad
    }
    
    override func viewWillAppear(_ animated: Bool) {
        titlelb.text = titlename
        tranType = txnType
        
        // Set up the activity indicator
        activityIndicator.center = self.view.center
        activityIndicator.color = UIColor.black
        activityIndicator.hidesWhenStopped = true
        
        // Add the activity indicator to the view
        self.view.addSubview(activityIndicator)
        
        voidTicketBut.setTitle(titlename, for: .normal)
        
        switch tranType {
            
        case .SALE:
            rrnTxtFld.isHidden = true
            amtTxtFld.text = "$"+nullStringToEmpty(string: amt)
            
        case .VOID:
            STS_SegCtrl.isHidden = true
            SBS_SegCtrl.isHidden = true
            STS_Label.isHidden = true
            SBS_Label.isHidden = true
            amtTxtFld.isHidden = true
            tip.isHidden = true
            feeTxtField.isHidden = true
            rrnTxtFld.isHidden = false
        case .REFUND:
            STS_SegCtrl.isHidden = true
            SBS_SegCtrl.isHidden = true
            STS_Label.isHidden = true
            SBS_Label.isHidden = true
            amtTxtFld.isHidden = false
            amtTxtFld.text = "$"+nullStringToEmpty(string: amt)
            rrnTxtFld.isHidden = true
            feeTxtField.isHidden = true
            tip.isHidden = true
        case .PREAUTH:
            STS_SegCtrl.isHidden = true
            SBS_SegCtrl.isHidden = true
            STS_Label.isHidden = true
            SBS_Label.isHidden = true
            amtTxtFld.isHidden = false
            amtTxtFld.text = "$"+nullStringToEmpty(string: amt)
            rrnTxtFld.isHidden = true
            feeTxtField.isHidden = true
            tip.isHidden = true
        case .TICKET:
            amtTxtFld.isHidden = false
            tip.isHidden = false
            feeTxtField.isHidden = false
            amtTxtFld.text = ""
            rrnTxtFld.isHidden = false
            STS_SegCtrl.isHidden = false
            SBS_SegCtrl.isHidden = false
            STS_Label.isHidden = false
            SBS_Label.isHidden = false
            
        default:
            
            amtTxtFld.isHidden = true
            tip.isHidden = true
            feeTxtField.isHidden = true
            rrnTxtFld.isHidden = false
        }
        
//        if amtTxtFld.text != "" {
//            amtTxtFld.isEnabled = false
//        }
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
    

    @IBAction func segmentControl_Changed(_ sender: UISegmentedControl) {
        if sender.tag == 1 { //Show Approval Screen
            switch sender.selectedSegmentIndex {
            case 0:
                segementCtrl_SAS_Value = true;
            case 1:
                segementCtrl_SAS_Value = false;
            default:
                segementCtrl_SAS_Value = true;
            }
        } else if sender.tag == 2 {// Show Tip Screen
            switch sender.selectedSegmentIndex {
            case 0:
                segementCtrl_STS_Value = true;
            case 1:
                segementCtrl_STS_Value = false;
            default:
                segementCtrl_STS_Value = true;
            }

        } else { //Show Breakup Screen
            switch sender.selectedSegmentIndex {
            case 0:
                segementCtrl_SBS_Value = true;
            case 1:
                segementCtrl_SBS_Value = false;
            default:
                segementCtrl_SBS_Value = true;
            }
        }
    }
    

    @IBAction func startTxn(_ sender: UIButton) {
        self.view.endEditing(true)
        
      
        switch tranType {
        case .SALE:
            
            let payload = TxnData(amount: nullStringToEmpty(string: amtTxtFld.text), feeAmount: nullStringToEmpty(string: feeTxtField.text), tipAmount: nullStringToEmpty(string: tip.text), currencyCode: .usd, tranType: .SALE, showTipScreen: segementCtrl_STS_Value, showBreakUpScreen: segementCtrl_SBS_Value, showApprovalScreen: segementCtrl_SAS_Value )
            
           print("<<<<<<< payload >>>>>>>", payload)
            readerInstance.startTransaction(params: payload, delegate: self)
           
            
        case .REFUND:
            let payload = TxnData(amount: nullStringToEmpty(string: amtTxtFld.text), currencyCode: .usd, tranType: .REFUND, showApprovalScreen: segementCtrl_SAS_Value)
            readerInstance.startTransaction(params: payload, delegate: self)
        case .PREAUTH:
            let payload = TxnData(amount: nullStringToEmpty(string: amtTxtFld.text), currencyCode: .usd, tranType: .PREAUTH, showApprovalScreen: segementCtrl_SAS_Value)
            readerInstance.startTransaction(params: payload, delegate: self)
        case .VOID:
            let payload = VoidTxnData(rrn: nullStringToEmpty(string: rrnTxtFld.text), tranType: .VOID, showApprovalScreen: segementCtrl_SAS_Value)
            readerInstance.startVoid(params: payload, delegate: self)
        case .TICKET:
            let payload = TicketTxnData(amount: nullStringToEmpty(string: amtTxtFld.text), feeAmount: nullStringToEmpty(string: feeTxtField.text), tipAmount: nullStringToEmpty(string: tip.text), currencyCode: .usd, tranType: .TICKET, rrn: nullStringToEmpty(string: rrnTxtFld.text), showTipScreen: segementCtrl_STS_Value,showBreakUpScreen: segementCtrl_SBS_Value,showApprovalScreen: segementCtrl_SAS_Value)
         
            readerInstance.startTicket(params: payload, delegate: self)
        default:
           // let payload = VoidTxnData(rrn: rrnTxtFld.text ?? "",tranType: .VOID)
           print(">>>payload")
           
            //readerInstance.startVoid(param: payload)
        }
    }
    
}




//MARK: - UITextFieldDelegate
@available(iOS 15.4, *)
extension TicketViewController : UITextFieldDelegate {
    func textFieldShouldReturn(_ textField: UITextField) -> Bool {
        textField.resignFirstResponder()
        return true
    }
    func textField(_ textField: UITextField, shouldChangeCharactersIn range: NSRange, replacementString string: String) -> Bool {
        
        if  textField == rrnTxtFld {
            
            return true
        }
        
        // Allow backspace
        if string.isEmpty {
            return true
        }
        
        // Check if the new character is numeric
        let isNumeric = "0123456789".contains(string)
        
        // If the character is not numeric, return false to prevent it from being entered
        if !isNumeric {
            return false
        }
        
        // Check the existing text in the text field
        guard let text = textField.text else {
            return true
        }
        
        // Get the full new text
        let newText = (text as NSString).replacingCharacters(in: range, with: string)
        
        // Format the text to include the decimal point
        if let formattedText = formatAmountText(newText) {
            textField.text =  formattedText
        }
        
        
        // Return false to prevent the default text change
        return false
    }
    
    private func formatAmountText(_ text: String) -> String? {
        // Remove any non-numeric characters
        let cleanedText = text.components(separatedBy: CharacterSet(charactersIn: "0123456789").inverted).joined()
        
        // Check if the cleaned text is not empty
        guard !cleanedText.isEmpty else {
            return nil
        }
        
        // Convert to double
        guard let amount = Double(cleanedText) else {
            return nil
        }
        
        // Format the amount with two decimal places
        let formattedAmount = String(format: "$%.2f", amount / 100)
        
        return formattedAmount
    }
}

@available(iOS 15.4, *)
extension TicketViewController: UITextViewDelegate {
    
    func textViewDidBeginEditing(_ textView: UITextView) {
        textView.resignFirstResponder()
    }
    func textViewDidEndEditing(_ textView: UITextView) {
        textView.resignFirstResponder()
    }
}

//MARK: ITap Delegates
@available(iOS 15.4, *)
extension TicketViewController {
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
    
    func clearTxtFld() {
        tip.text = ""
        rrnTxtFld.text = ""
        amtTxtFld.text = ""
    }
}
