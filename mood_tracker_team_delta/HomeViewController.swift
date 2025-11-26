//
//  HomeViewController.swift
//  mood_tracker_team_delta
//
//  Created by william on 3/14/22.
//

import UIKit
extension String {
    func base64ToImage() -> UIImage? {
        if let url = URL(string: self),let data = try? Data(contentsOf: url),let image = UIImage(data: data) {
            return image
        }
        return nil
    }
}
extension UIImageView {
    func load(url: URL) {
        DispatchQueue.global().async { [weak self] in
            if let data = try? Data(contentsOf: url) {
                if let image = UIImage(data: data) {
                    DispatchQueue.main.async {
                        self?.image = image
                    }
                }
            }
        }
    }
}
extension Data {
    static func decodeUrlSafeBase64(_ value: String) throws -> Data {
        var stringtoDecode: String = value.replacingOccurrences(of: "-", with: "+")
        stringtoDecode = stringtoDecode.replacingOccurrences(of: "_", with: "/")
        switch (stringtoDecode.utf8.count % 4) {
            case 2:
                stringtoDecode += "=="
            case 3:
                stringtoDecode += "="
            default:
                break
        }
        guard let data = Data(base64Encoded: stringtoDecode, options: [.ignoreUnknownCharacters]) else {
            throw NSError(domain: "decodeUrlSafeBase64", code: 1,
                        userInfo: [NSLocalizedDescriptionKey: "Can't decode base64 string"])
        }
        return data
    }
}
class HomeViewController: UIViewController {
    
    struct ActiveUser{
        static var email = ""
        static var fullName = ""
    }
    
    struct FullName: Decodable{
        let fname : String
        let lname : String
    }
    @IBOutlet weak var nameLabel: UILabel!
    @IBOutlet weak var pfpImageView: UIImageView!
    override func viewDidLoad() {
        super.viewDidLoad()
        print("LOG: User \(ActiveUser.email) sucessfully logged in.")
        
        
        let urlString = "https://cs.okstate.edu/~wgebhar/nameGet.php?email=\(ActiveUser.email)"
        guard let url = URL(string: urlString) else{
                    print("Invalid URL")
                    return
                }
                let task = URLSession.shared.dataTask(with: url)
                {(data, response, error) in
                    guard error == nil else{
                        print("URL Session error: \(error!)")
                        return
                    }
                    guard let data = data else{
                        print("No Data recieved")
                        return
                    }
                    do{
                        
                        let json = try JSONDecoder().decode([FullName].self, from: data)
                        
                        ActiveUser.fullName = "\(json[0].fname) \(json[0].lname)"
                        //print(ActiveUser.fullName)
                        DispatchQueue.main.async {
                            self.nameLabel.text = ActiveUser.fullName
                        }
                        
                        
                    }catch let error as NSError{
                            print("Error serializing JSON Data: \(error)")
                        }
                    }
                task.resume();
        
        //pfpImageView.load(url: URL(string: "https://cs.okstate.edu/~wgebhar/pfpGet.php?email=admin@admin.com")!)
        
        //fillPFP()
        //pfpImageView.image = "https://cs.okstate.edu/~wgebhar/pfpGet.php?email=\(HomeViewController.ActiveUser.email)".base64ToImage()
        //let urlTwo = URL(string: "https://cs.okstate.edu/~wgebhar/pfpGet.php?email=\(HomeViewController.ActiveUser.email)")!
        /*let urlTwo = URL(string: "https://cs.okstate.edu/~wgebhar/pfpGet.php?email=admin@admin.com")!
        //pfpImageView.image = "https://cs.okstate.edu/~wgebhar/pfpGet.php?\(HomeViewController.ActiveUser.email)".base64ToImage()
        
        let taskTwo = URLSession.shared.dataTask(with: urlTwo) {(data, response, error) in
            guard let data = data else { return }
            let str = String(data: data, encoding: .utf8)!
            let dataDecode : Data = Data(base64Encoded: str)!
            DispatchQueue.main.async {
                let decodedimage = UIImage(data: dataDecode)
                self.pfpImageView.image = decodedimage
            }
        }
        taskTwo.resume()
        */
        
            /*let taskTwo = URLSession.shared.dataTask(with: urlTwo) {(data, response, error) in
            guard let data = data else { return }
            DispatchQueue.main.async {
                let dataDecoded : Data = Data(base64Encoded: String(decoding: data, as: UTF8.self))!
                let decodedimage = UIImage(data: dataDecoded)
                self.pfpImageView.image = decodedimage
            }
            //let imageData = Data(base64Encoded: data)
            //let image = UIImage(data: imageData!)
            //self.pfpImageView.image = image
        }
       	 taskTwo.resume()*/
        
        // Do any additional setup after loading the view.
    }
    func fillPFP(){
        let url = URL(string: "https://cs.okstate.edu/~wgebhar/pfpGet.php?email=\(HomeViewController.ActiveUser.email)")!
        
        let getData = URLSession.shared.dataTask(with: url) {(data, _, error) in
            guard let data = data, error == nil else{
                return
            }
                DispatchQueue.main.async {
                    let image = UIImage(data: data)
                    self.pfpImageView.image = image
                }
            }
        getData.resume()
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

    /*
    // MARK: - Navigation

    // In a storyboard-based application, you will often want to do a little preparation before navigation
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        // Get the new view controller using segue.destination.
        // Pass the selected object to the new view controller.
    }
    */

}
