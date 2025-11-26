//
//  LogViewController.swift
//  mood_tracker_team_delta
//
//  Created by william on 3/14/22.
//

import UIKit


class LogViewController: UIViewController {

    @IBOutlet weak var greatButton: UIButton!
    @IBOutlet weak var goodButton: UIButton!
    @IBOutlet weak var averageButton: UIButton!
    @IBOutlet weak var badButton: UIButton!
    @IBOutlet weak var awfulButton: UIButton!
    @IBOutlet weak var messageLabel: UILabel!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        messageLabel.text = "How was your day, \n\(HomeViewController.ActiveUser.fullName.components(separatedBy: " ")[0])?"
        // Do any additional setup after loading the view.
        //Make the nav bar transparent on this page
        self.navigationController!.navigationBar.setBackgroundImage(UIImage(), for: .default)
        self.navigationController!.navigationBar.shadowImage = UIImage()
        self.navigationController!.navigationBar.isTranslucent = true
    }
    
    
    // MARK: - Navigation

    // In a storyboard-based application, you will often want to do a little preparation before navigation
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        // Get the new view controller using segue.destination.
        // Pass the selected object to the new view controller.
        let notesViewController = segue.destination as! DailyNotesViewController
        let mood = (sender as AnyObject).currentTitle!
        notesViewController.rating = mood!
        
        
        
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


