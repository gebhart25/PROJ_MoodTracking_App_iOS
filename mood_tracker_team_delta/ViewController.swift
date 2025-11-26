//
//  ViewController.swift
//  mood_tracker_team_delta
//
//  Created by william on 3/14/22.
//

import UIKit

class ViewController: UIViewController {

    @IBOutlet weak var emailTextField: UITextField!
    @IBOutlet weak var passwordTextField: UITextField!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        passwordTextField.isSecureTextEntry = true
        passwordTextField.textColor = UIColor.white
        emailTextField.textColor = UIColor.white
        // Do any additional setup after loading the view.
    }
    
    //Overide these functions to hide the nav bar on this page because it is not needed.
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        navigationController?.setNavigationBarHidden(true, animated: animated)
    }
    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
        navigationController?.setNavigationBarHidden(false, animated: animated)
    }
    @IBAction func signInTapped(_ sender: Any) {
        let SignInEmail = emailTextField.text!
        let SignInPassword = passwordTextField.text!
        var test = false
        //If sign in is successful, we need send the current user's email to
        //The home view controller for use throughout the applicaton
        if ((emailTextField.text?.isEmpty)! || (passwordTextField.text?.isEmpty)!) {
            
            displayMyAlertMessage(userMessage: "All fields are required");
            
            return;
        }
           
            let url = URL(string: "https://cs.okstate.edu/~vcrews/userSignIn.php?SignInEmail=\(SignInEmail)&SignInPassword=\(SignInPassword)")!
            
            let task = URLSession.shared.dataTask(with: url) {(data, response, error) in
                guard let data = data else { return }
                //HomeViewController.ActiveUser.email = signUpEmail
               // HomeViewController.ActiveUser.password = signUpPassword
                print(String(data: data, encoding: .utf8)!)
                let str = String(decoding: data, as: UTF8.self)
                
                if str.contains("/"), let last = str.components(separatedBy: "/").last {
                    
                if (last == "You are signed in! Please continue.") {
                    test = true
                self.displayMyAlertMessage(userMessage: "You are signed in! Please continue.")
                }
                    if(last == "You are signed in! Please continue.") {
                   DispatchQueue.main.async {
                    
                       //self.performSegue(withIdentifier: "SignInHomeVC", sender: nil)
                        }
                    }
                }
                else {
                    self.displayMyAlertMessage(userMessage: "User does not exist. Please create account or try again later.");
                    //self.shouldPerformSegue(withIdentifier: "SignInVC", sender: nil)
                }
                
            }
             //do {
            //self.displayMyAlertMessage(userMessage: "New User Added!");
            //}
            
            task.resume()
            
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
    
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        // Get the new view controller using segue.destination.
        // Pass the selected object to the new view controller.
        let userEmail = emailTextField.text
        HomeViewController.ActiveUser.email = userEmail!
        
        
        
        
        //if (segue.identifier == "greatSegue"){
        //    let notesViewController = segue.destination as! DailyNotesViewController
            //error here
        //    let mood = sender as! String
         //   notesViewController.text = mood
        //}
        
        //if (segue.identifier == "goodSegue"){
       //     let notesViewController = segue.destination as! DailyNotesViewController
            //error here
        //    let mood = sender as! String
        //    notesViewController.text = mood
        //}
    }
    



}
