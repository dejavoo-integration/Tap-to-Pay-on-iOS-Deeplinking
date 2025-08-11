//
//  RegistrationViewController.swift
//  IceCream
//
//  Created by Giri on 2/10/25.
//

import UIKit
import DeepLinking

class RegistrationViewController: BaseViewController {
    
    @IBOutlet weak var titlelb:UILabel!
    @IBOutlet weak var txt: UITextView!
    @IBOutlet weak var tpnTxtFld: UITextField!
    @IBOutlet weak var merchantCode: UITextField!
    
   // let readerInstance = Wrapper()
    var callBack_Response: String?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        merchantCode.keyboardType = .numberPad
        tpnTxtFld.keyboardType = .numberPad
        tpnTxtFld.delegate = self
        merchantCode.delegate = self
        tpnTxtFld.text = ""
        merchantCode.text = "" //5
        txt.isEditable = false
    }
    
    
    override func viewDidDisappear(_ animated: Bool) {
        NotificationCenter.default.removeObserver(self)
    }
      

    override func viewWillAppear(_ animated: Bool) {
        titlelb.text = titlename ?? "Registration"
        txt.text = nullStringToEmpty(string: callBack_Response) 
    }
    
    override func viewWillDisappear(_ animated: Bool) {
        NotificationCenter.default.removeObserver(self)
    }
   
    deinit {
        // Remove observers when the view controller is deallocated
        NotificationCenter.default.removeObserver(self)
    }
    
    @IBAction func registerDeviceAC(_ sender: UIButton) {
        
        self.tpnTxtFld.endEditing(true)
        
        guard nullStringToEmpty(string: tpnTxtFld.text) != "" else {
            let alert = UIAlertController(title: "Alert", message: "Enter TPN", preferredStyle: .alert)
            alert.addAction(UIAlertAction(title: "OK", style: .default, handler: nil))
            self.present(alert, animated: true, completion: nil)
            return
        }
        
        guard nullStringToEmpty(string: merchantCode.text) != "" else {
            let alert = UIAlertController(title: "Alert", message: "Enter Merchant Code", preferredStyle: .alert)
            alert.addAction(UIAlertAction(title: "OK", style: .default, handler: nil))
            self.present(alert, animated: true, completion: nil)
            return
        }
        
        let payload = RegisterData(tpn: nullStringToEmpty(string: tpnTxtFld.text), merchantCode: nullStringToEmpty(string: merchantCode.text))
       
        readerInstance.downloadParameter(param: payload, delegate: self)
    }
}

//MARK: ITap Delegates
@available(iOS 15.4, *)
extension RegistrationViewController {
//    : DLProtocolV2
//    func didReceiveV2Response(success: URL?) {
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


//MARK: - UITextFieldDelegate
@available(iOS 15.4, *)
extension RegistrationViewController : UITextFieldDelegate {
    
    func textFieldShouldReturn(_ textField: UITextField) -> Bool {
         textField.resignFirstResponder()
         return true
    }
    // UITextFieldDelegate method to enforce 12-digit limit
        func textField(_ textField: UITextField, shouldChangeCharactersIn range: NSRange, replacementString string: String) -> Bool {
            // Get the current text in the text field
            let currentText = textField.text ?? ""
            
            // Create the updated text after the change
            let updatedText = (currentText as NSString).replacingCharacters(in: range, with: string)
            
            // Ensure the updated text is numeric and no more than 12 characters long
            let isNumeric = updatedText.allSatisfy { $0.isNumber }
            let isWithinLimit = updatedText.count <= 12

            return isNumeric && isWithinLimit
        }
}

@available(iOS 15.4, *)
extension RegistrationViewController: UITextViewDelegate {
    
    func textViewDidBeginEditing(_ textView: UITextView) {
        textView.resignFirstResponder()
    }
    func textViewDidEndEditing(_ textView: UITextView) {
        textView.resignFirstResponder()
    }
}
