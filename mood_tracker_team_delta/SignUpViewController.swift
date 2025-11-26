//
//  SignUpViewController.swift
//  mood_tracker_team_delta
//
//  Created by william on 3/14/22.
//

import UIKit
import CoreData

class SignUpViewController: UIViewController {

    @IBOutlet weak var passwordTextField: UITextField!
    @IBOutlet weak var emailTextField: UITextField!
    @IBOutlet weak var fnameTextField: UITextField!
    @IBOutlet weak var lnameTextField: UITextField!
    
    override func viewDidLoad() {
        super.viewDidLoad()

        //Make the nav bar transparent on this page
        self.navigationController!.navigationBar.setBackgroundImage(UIImage(), for: .default)
        self.navigationController!.navigationBar.shadowImage = UIImage()
        self.navigationController!.navigationBar.isTranslucent = true
        
        passwordTextField.isSecureTextEntry = true
        passwordTextField.textColor = UIColor.white
        emailTextField.textColor = UIColor.white
        
        // Do any additional setup after loading the view.
    }
    @IBAction func continueButtonTapped(_ sender: Any) {
        let SignUpEmail = emailTextField.text!
        let SignUpPassword = passwordTextField.text!
        let SignUpfName = fnameTextField.text!
        let SignUplName = lnameTextField.text!
        struct SignUpError: Decodable {
            let errorMessage: String
        }
        
        
        if ((emailTextField.text?.isEmpty)! || (passwordTextField.text?.isEmpty)! || (fnameTextField.text?.isEmpty)! || (lnameTextField.text?.isEmpty)!) {
            
            displayMyAlertMessage(userMessage: "All fields are required");
            
            return
        }
        let url = URL(string: "https://cs.okstate.edu/~vcrews/userSignUp.php?SignUpEmail=\(SignUpEmail)&SignUpPassword=\(SignUpPassword)&SignUpfName=\(SignUpfName)&SignUplName=\(SignUplName)")!
        
        let task = URLSession.shared.dataTask(with: url) {(data, response, error) in
            
            guard error == nil else {
                print("URL Session error:\(error!)")
                return
            }
            guard let data = data else {
               // print("No data received")
                return
                
            }
            //do { let json = try JSONDecoder().decode(SignUpError.self, from: data)
              //  print(json)
            //}
           // catch let error as NSError {
            //    print("Error serializing JSON Data: \(error)")
           // }
           print(String(data: data, encoding: .utf8)!)
            let str = String(decoding: data, as: UTF8.self)
            
            if str.contains("/"), let last = str.components(separatedBy: "/").last {
                
            if (last == "user already exists") {
            self.displayMyAlertMessage(userMessage: "User already exists. Please make a new account or Sign In.")
                }
            }
            else {
                self.displayMyAlertMessage(userMessage: "New User Added! Please Sign in.");
            }
            
        }
         //do {
        //self.displayMyAlertMessage(userMessage: "New User Added!");
        //}
        
        task.resume()
        //self.displayMyAlertMessage(userMessage: "New User Added! Please Sign in.");
    }
    
    
    
           
        
    
    func displayMyAlertMessage (userMessage: String) {
        
        DispatchQueue.main.async {
            
        
        let myAlert = UIAlertController(title : "Alert", message: userMessage, preferredStyle: UIAlertController.Style.alert);
        
            let okAction = UIAlertAction(title: "OK", style: UIAlertAction.Style.default) {
                (ACTION: UIAlertAction!) in
                print("Ok button tapped")
                DispatchQueue.main.async {
                    self.dismiss(animated: true, completion: nil)
                }
            }
        
        myAlert.addAction(okAction);
        
        self.present(myAlert, animated:true, completion:nil);
    }
}
    
}
    

    /*
    // MARK: - Navigation

    // In a storyboard-based application, you will often want to do a little preparation before navigation
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        // Get the new view controller using segue.destination.
        // Pass the selected object to the new view controller.
    }
    */


