//
//  AccountSettingsViewController.swift
//  mood_tracker_team_delta
//
//  Created by william on 4/15/22.
//

import UIKit

class AccountSettingsViewController: UIViewController, UIImagePickerControllerDelegate & UINavigationControllerDelegate {
    
    //TODO: Add alert message showing that DB updates were sucessful on each UPDATE method
    
    
    var activeUserEmail = HomeViewController.ActiveUser.email
    
    @IBOutlet weak var imagePrev: UIImageView!
    @IBOutlet weak var savePfpButton: UIButton!
    @IBOutlet weak var changeEmailButton: UIButton!
    @IBOutlet weak var changePasswordButton: UIButton!
    @IBOutlet weak var curPasswordTextField: UITextField!
    @IBOutlet weak var newPasswordTextField: UITextField!
    @IBOutlet weak var newEmailTextField: UITextField!
    var imageSelecter = UIImagePickerController()
    override func viewDidLoad() {
        super.viewDidLoad()
        imageSelecter.delegate = self
        curPasswordTextField.isSecureTextEntry = true
        newPasswordTextField.isSecureTextEntry = true
        curPasswordTextField.textColor = UIColor.white
        newPasswordTextField.textColor = UIColor.white
        newEmailTextField.textColor = UIColor.white
    }
    

    @IBAction func cameraRollSelected(_ sender: Any) {
        imageSelecter.sourceType = .photoLibrary
        imageSelecter.allowsEditing = true
        present(imageSelecter, animated: true, completion: nil)
        
        
    }
    
    func imagePickerController(_ picker: UIImagePickerController, didFinishPickingMediaWithInfo info: [UIImagePickerController.InfoKey : Any]){
        picker.dismiss(animated: true, completion: nil)
        guard let image = info[.editedImage] as? UIImage else { return }
        self.imagePrev.image = image
    }
    
    
    @IBAction func savePfp(_ sender: Any) {
        
        let imageData: Data = imagePrev.image!.pngData()!
        let imageStr: String = imageData.base64EncodedString()
        var imageFilepath = ""
        let alert = UIAlertController(title: "Loading", message: "Please wait...", preferredStyle: .alert)
        present(alert, animated: true, completion: nil)
 
        let urlString: String = "imageStr=" + imageStr
         
        var request: URLRequest = URLRequest(url: URL(string: "https://cs.okstate.edu/~wgebhar/pfpPost2.php")!)
        request.setValue("application/x-www-form-urlencoded", forHTTPHeaderField: "Content-Type")
        request.httpMethod = "POST"
        request.httpBody = urlString.data(using: .utf8)
 
        NSURLConnection.sendAsynchronousRequest(request, queue: .main, completionHandler: { (request, data, error) in
            
            guard let data = data else {
                return
            }
 
            let responseString: String = String(data: data, encoding: .utf8)!
            imageFilepath = responseString.components(separatedBy: .whitespacesAndNewlines).joined()
            let url = URL(string: "https://cs.okstate.edu/~wgebhar/pfpUpdate.php?email=\(HomeViewController.ActiveUser.email)&comment=\(imageFilepath)")!

            let task = URLSession.shared.dataTask(with: url) {(data, response, error) in
                guard let data = data else { return }
                print(String(data: data, encoding: .utf8)!)
            }
            task.resume()
            
            
            alert.dismiss(animated: true, completion: {
 
                let messageAlert = UIAlertController(title: "Success", message: responseString, preferredStyle: .alert)
                messageAlert.addAction(UIAlertAction(title: "OK", style: .default, handler: { (action: UIAlertAction!) in
                    //
                }))
 
                self.present(messageAlert, animated: true, completion: nil)
            })
        })
    }
    
    
    @IBAction func changePassword(_ sender: Any) {
        let curPass = curPasswordTextField.text!
        let newPass = newPasswordTextField.text!
        print("\nLOG: Current Password: \(curPass)\nNew Password     :\(newPass)")
        if newPass.isEmpty{
            print("EMPTY PASS NOT ALLOWED")//placeholder
            return//Display notice saying the user cannot have an empty password
        }
        
        let url = URL(string: "https://cs.okstate.edu/~wgebhar/passwordUpdate.php?email=\(HomeViewController.ActiveUser.email)&curPass=\(curPass)&newPass=\(newPass)")!

        let task = URLSession.shared.dataTask(with: url) {(data, response, error) in
            guard let data = data else { return }
            print(String(data: data, encoding: .utf8)!)
        }
        task.resume()
        
    }
    
    @IBAction func changeEmail(_ sender: Any) {
        let newEmail = newEmailTextField.text!
        let url = URL(string: "https://cs.okstate.edu/~wgebhar/emailUpdate.php?curEmail=\(HomeViewController.ActiveUser.email)&newEmail=\(newEmail)")!

        let task = URLSession.shared.dataTask(with: url) {(data, response, error) in
            guard let data = data else { return }
            HomeViewController.ActiveUser.email = newEmail
            print(String(data: data, encoding: .utf8)!)
        }
        task.resume()
        
    }
    /*
    // MARK: - Navigation

    // In a storyboard-based application, you will often want to do a little preparation before navigation
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        // Get the new view controller using segue.destination.
        // Pass the selected object to the new view controller.
    }
    */

}
