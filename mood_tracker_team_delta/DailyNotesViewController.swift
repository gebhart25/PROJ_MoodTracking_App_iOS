//
//  DailyNotesViewController.swift
//  mood_tracker_team_delta
//
//  Created by The Borg on 4/16/22.
//

import UIKit

class DailyNotesViewController: UIViewController, UIImagePickerControllerDelegate & UINavigationControllerDelegate {
    
    @IBOutlet var textView: UITextView!
    @IBOutlet var moodLabel: UILabel!
    @IBOutlet var imageView: UIImageView!
    @IBOutlet weak var imagePrev: UIImageView!
    
    var imageSelecter = UIImagePickerController()
    var rating = "[RATING]"
    var dayComment = " "

    override func viewDidLoad() {
        super.viewDidLoad()
        moodLabel.text = "Why was your day \(rating.lowercased())?"
        imageSelecter.delegate = self
        
        
        self.navigationController!.navigationBar.setBackgroundImage(UIImage(), for: .default)
        self.navigationController!.navigationBar.shadowImage = UIImage()
        self.navigationController!.navigationBar.isTranslucent = true
        // Do any additional setup after loading the view.
    }
    

    @IBAction func cameraRollSelected(_ sender: Any) {
        imageSelecter.sourceType = .photoLibrary
        imageSelecter.allowsEditing = true
        present(imageSelecter, animated: true, completion: nil)
    }
    
     
     func imagePickerController(_ picker: UIImagePickerController, didFinishPickingMediaWithInfo info: [UIImagePickerController.InfoKey : Any]){
         picker.dismiss(animated: true, completion: nil)
         guard let image = info[.editedImage] as? UIImage else { return }
         self.imageView.image = image
     }
     
    
    @IBAction func saveButtonTapped(_ sender: Any) {
        
        if imagePrev.image != nil || imagePrev.image!.pngData() != UIImage(named: "image_orange")!.pngData() {
            // setting varaiables.
            //let rating = r    ating
            let dateFormatter = DateFormatter()
            dateFormatter.dateFormat = "yyyy-MM-dd"
            let rateDate = dateFormatter.string(from: Date())
            // let dayPhoto = imageSelector.image
            var dayComment = textView.text
            if ((dayComment?.isEmpty) != nil) {
                dayComment = ""
            }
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
                print(imageFilepath)
                let url = URL(string: "https://cs.okstate.edu/~wgebhar/logPostWithImage.php?email=\(HomeViewController.ActiveUser.email)&rateDate=\(rateDate)&rating=\(self.rating)&dayPhoto=\(imageFilepath)&dayComment=\(dayComment!)")!
                let task = URLSession.shared.dataTask(with: url) {(data, response, error) in
                    guard let data = data else { return }
                    print(String(data: data, encoding: .utf8)!)
                }
                task.resume()
                
                
                alert.dismiss(animated: true, completion: {
     
                    let messageAlert = UIAlertController(title: "Success", message: "", preferredStyle: .alert)
                    messageAlert.addAction(UIAlertAction(title: "OK", style: .default, handler: { (action: UIAlertAction!) in
                        //
                    }))
     
                    self.present(messageAlert, animated: true, completion: nil)
                })
            })
        } else{
            // setting varaiables.
            //let rating = r    ating
            let dateFormatter = DateFormatter()
            dateFormatter.dateFormat = "yyyy-MM-dd"
            let rateDate = dateFormatter.string(from: Date())
            // let dayPhoto = imageSelector.image
            var dayComment = textView.text
            if ((dayComment?.isEmpty) != nil) {
                dayComment = ""
            }
        //save change
            let url = URL(string: "https://cs.okstate.edu/~wgebhar/logPost.php?email=\(HomeViewController.ActiveUser.email)&rateDate=\(rateDate)&rating=\(rating)&dayComment=\(dayComment!)")! //"https://cs.okstate.edu/~wgebhar/logPost.php?email=&rateDate=2022-04-20&rating=\(rating)&dayComment=\'NONE\'")!

            let task = URLSession.shared.dataTask(with: url) {(data, response, error) in
                guard let data = data else { return }
                print(String(data: data, encoding: .utf8)!)
            }
            task.resume()
        }
        
        
        
        
        
        
        
        
        
        
        
        /*var imagePath = saveImage()
        print("IMAGE: \(imagePath)")
        if imagePath.isEmpty == false{
            print("here")
            //https://cs.okstate.edu/~wgebhar/logPostWithImage.php?email=admin@admi/.com&rateDate=2022-04-18&rating=Great&dayComment=TEST&dayPhoto=TEST
            
            // setting varaiables.
            //let rating = r    ating
            let dateFormatter = DateFormatter()
            dateFormatter.dateFormat = "yyyy-MM-dd"
            let rateDate = dateFormatter.string(from: Date())
            // let dayPhoto = imageSelector.image
            var dayComment = textView.text
            if ((dayComment?.isEmpty) != nil) {
                dayComment = ""
            }
        //save change
            let url = URL(string: "https://cs.okstate.edu/~wgebhar/logPost.php?email=\(HomeViewController.ActiveUser.email)&rateDate=\(rateDate)&rating=\(rating)&dayComment=\(dayComment!)&dayComment=\(imagePath)")!

            let task = URLSession.shared.dataTask(with: url) {(data, response, error) in
                guard let data = data else { return }
                print(String(data: data, encoding: .utf8)!)
            }
            task.resume()
        }
        else{
            // setting varaiables.
            //let rating = r    ating
            let dateFormatter = DateFormatter()
            dateFormatter.dateFormat = "yyyy-MM-dd"
            let rateDate = dateFormatter.string(from: Date())
            // let dayPhoto = imageSelector.image
            var dayComment = textView.text
            if ((dayComment?.isEmpty) != nil) {
                dayComment = ""
            }
        //save change
            let url = URL(string: "https://cs.okstate.edu/~wgebhar/logPost.php?email=\(HomeViewController.ActiveUser.email)&rateDate=\(rateDate)&rating=\(rating)&dayComment=\(dayComment!)")! //"https://cs.okstate.edu/~wgebhar/logPost.php?email=&rateDate=2022-04-20&rating=\(rating)&dayComment=\'NONE\'")!

            let task = URLSession.shared.dataTask(with: url) {(data, response, error) in
                guard let data = data else { return }
                print(String(data: data, encoding: .utf8)!)
            }
            task.resume()
        }*/
        
        
        
        
        	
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
