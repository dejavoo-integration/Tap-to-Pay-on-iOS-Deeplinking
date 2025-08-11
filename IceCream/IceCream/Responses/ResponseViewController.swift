//
//  ResponseViewControlle.swift
//  IceCream
//
//  Created by SivaKumar S on 5/14/25.
//

import UIKit

//class ResponseViewController: UIViewController {
//    static let identifier = "ResponseViewController"
//    private let textView = UITextView()
//    var received_Response: String?
//    private let closeButton = UIButton(type: .system)
//
//    override func viewDidLoad() {
//        super.viewDidLoad()
//        setupUI()
//        displayResponse()
//    }
//
//    private func setupUI() {
//        view.backgroundColor = .white
//
//        // Setup TextView
//        textView.isEditable = false
//        textView.translatesAutoresizingMaskIntoConstraints = false
//        view.addSubview(textView)
//
//        // Setup Close Button
//        closeButton.setTitle("Close", for: .normal)
//        closeButton.translatesAutoresizingMaskIntoConstraints = false
//        closeButton.addTarget(self, action: #selector(closeTapped), for: .touchUpInside)
//        view.addSubview(closeButton)
//
//        // Constraints
//        NSLayoutConstraint.activate([
//            closeButton.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 10),
//            closeButton.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
//
//            textView.topAnchor.constraint(equalTo: closeButton.bottomAnchor, constant: 10),
//            textView.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
//            textView.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
//            textView.bottomAnchor.constraint(equalTo: view.bottomAnchor, constant: -20),
//        ])
//    }
//
//    private func displayResponse() {
//        // Simulate a response text
//        //textView.text = (1...100).map { "Line \($0)" }.joined(separator: "\n")
//        textView.text =  received_Response
//        textView.scrollRangeToVisible(NSRange(location: 0, length: 0)) // Scroll to top
//    }
//
//    @objc private func closeTapped() {
//        let sceneDel = SceneDelegate()
//        guard let collectionVC = UIStoryboard(name: "Main", bundle: nil).instantiateViewController(withIdentifier: "CollectionListVC") as? CollectionListVC else {return}
//        let navigationConroller = UINavigationController(rootViewController: collectionVC)
//        navigationConroller.navigationBar.isHidden = true
//        navigationConroller.pushViewController(collectionVC, animated: true)
//    }
//}



class ResponseViewController: UIViewController {
    
    private let textView = UITextView()
    private let closeButton = UIButton(type: .system)

    var responseText: String = "" // This will be set before pushing the view controller

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .white
        setupTextView()
        setupCloseButton()
    }

    private func setupTextView() {
        textView.translatesAutoresizingMaskIntoConstraints = false
        textView.text = responseText
        textView.font = UIFont.systemFont(ofSize: 16)
        textView.isEditable = false
        textView.layer.borderWidth = 1
        textView.layer.borderColor = UIColor.gray.cgColor
        textView.layer.cornerRadius = 8
        view.addSubview(textView)

        NSLayoutConstraint.activate([
            textView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 20),
            textView.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 16),
            textView.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -16),
           // textView.bottomAnchor.constraint(equalTo: view.centerYAnchor)
            textView.heightAnchor.constraint(equalToConstant: 650)
        ])
    }

    private func setupCloseButton() {
        closeButton.translatesAutoresizingMaskIntoConstraints = false
        closeButton.setTitle("Close", for: .normal)
        closeButton.titleLabel?.font = UIFont.boldSystemFont(ofSize: 18)
        closeButton.addTarget(self, action: #selector(closeTapped), for: .touchUpInside)
        view.addSubview(closeButton)

        NSLayoutConstraint.activate([
            closeButton.topAnchor.constraint(equalTo: textView.bottomAnchor, constant: 20),
            closeButton.centerXAnchor.constraint(equalTo: view.centerXAnchor)
        ])
    }

    @objc private func closeTapped() {
        navigationController?.popViewController(animated: true)
    }
}
