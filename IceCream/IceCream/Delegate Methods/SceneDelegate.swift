//
//  SceneDelegate.swift
//  IceCream
//
//  Created by Giri on 2/3/25.
//

import UIKit
import DeepLinking

class SceneDelegate: UIResponder, UIWindowSceneDelegate {

    var window: UIWindow?
    var navigationController: UINavigationController?
    
    //Create a variable to access the methods
    var readerInstance = Wrapper()


    func scene(_ scene: UIScene, willConnectTo session: UISceneSession, options connectionOptions: UIScene.ConnectionOptions) {
        // Use this method to optionally configure and attach the UIWindow `window` to the provided UIWindowScene `scene`.
        // If using a storyboard, the `window` property will automatically be initialized and attached to the scene.
        // This delegate does not imply the connecting scene or session are new (see `application:configurationForConnectingSceneSession` instead).
        guard let _ = (scene as? UIWindowScene) else { return }
        routeToRegisterVC(res: "", regFlag: false)
    }

    func sceneDidDisconnect(_ scene: UIScene) {
        // Called as the scene is being released by the system.
        // This occurs shortly after the scene enters the background, or when its session is discarded.
        // Release any resources associated with this scene that can be re-created the next time the scene connects.
        // The scene may re-connect later, as its session was not necessarily discarded (see `application:didDiscardSceneSessions` instead).
    }

    func sceneDidBecomeActive(_ scene: UIScene) {
        // Called when the scene has moved from an inactive state to an active state.
        // Use this method to restart any tasks that were paused (or not yet started) when the scene was inactive.
    }

    func sceneWillResignActive(_ scene: UIScene) {
        // Called when the scene will move from an active state to an inactive state.
        // This may occur due to temporary interruptions (ex. an incoming phone call).
    }

    func sceneWillEnterForeground(_ scene: UIScene) {
        // Called as the scene transitions from the background to the foreground.
        // Use this method to undo the changes made on entering the background.
    }

    func sceneDidEnterBackground(_ scene: UIScene) {
        // Called as the scene transitions from the foreground to the background.
        // Use this method to save data, release shared resources, and store enough scene-specific state information
        // to restore the scene back to its current state.
    }
    
    func routeToRegisterVC(res: String, regFlag: Bool) {
        //Redirect to TPN screen for user login
        guard let regView =  UIStoryboard(name: "Main", bundle: nil).instantiateViewController(withIdentifier: "RegistrationViewController") as? RegistrationViewController else { return }
        regView.callBack_Response = res
        let navigationController = UINavigationController(rootViewController: regView)
        self.navigationController = navigationController
        navigationController.navigationBar.isHidden = true
        window?.rootViewController = navigationController
        window?.makeKeyAndVisible()
    }
    
    func routeToTrnxVC(res: String) {
          guard let trnxView = UIStoryboard(name: "Main", bundle: nil).instantiateViewController(withIdentifier: "TicketViewController") as? TicketViewController else {return}
          let navigationConroller = UINavigationController(rootViewController: trnxView)
          navigationConroller.navigationBar.isHidden = true
          window?.rootViewController = navigationConroller
          window?.makeKeyAndVisible()
      }
    
    func routeInitialVC() {
        let rootVC = CollectionListVC() // Replace with your actual root VC
            let navigationController = UINavigationController(rootViewController: rootVC)

            window?.rootViewController = navigationController
            window?.makeKeyAndVisible()
    }
    
    func routeToResponseVC(res: String) {
        let responseVC = ResponseViewController()
        responseVC.responseText = res
        if !(navigationController?.topViewController is ResponseViewController) {
            navigationController?.pushViewController(responseVC, animated: true)
        } else {
            window?.rootViewController = navigationController
            window?.makeKeyAndVisible()
        }
    }
}

extension SceneDelegate {
    public func scene(_ scene: UIScene, openURLContexts URLContexts: Set<UIOpenURLContext>) {
        let newURL = URL(string:  (nullStringToEmpty(string: URLContexts.first?.url.absoluteString)))
        let getResponse =  readerInstance.parseURL(strURL: newURL!)
        if let data = getResponse.data(using: .utf8) {
            do {
                if let jsonDict = try JSONSerialization.jsonObject(with: data, options: []) as? [String: Any] {
//                    print("Converted JSON Dictionary: \(jsonDict)")
                    let spinResponse = jsonDict["Spin_Response"] as? [String: Any]
                    let extData = spinResponse?["ExtData"] as? [String: Any]
                    let responseCode = spinResponse?["HostResponseCode"] as? String
                    if responseCode == "00" && extData?.count == 0 { //Reg success
                        routeToRegisterVC(res: getResponse, regFlag: true)
                    } else {
                        
                        if extData?.count ?? 0 > 0 {//Txn success or failure
                            routeToResponseVC(res: getResponse)
                        } else { //common failure
                            routeToRegisterVC(res: getResponse, regFlag: true)
                        }
                    }
                }
            } catch {
                print("JSON parsing error: \(error)")
            }
        }
    }
}
