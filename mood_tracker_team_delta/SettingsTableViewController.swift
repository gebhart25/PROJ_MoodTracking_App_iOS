//
//  SettingsTableViewController.swift
//  mood_tracker_team_delta
//
//  Created by william on 3/14/22.
//

import UIKit

class SettingsTableViewController: UITableViewController {
    
    let settingsSubSections = ["General", "Account", "About Us", "", "", "", "", "Log Out"]

    override func viewDidLoad() {
        super.viewDidLoad()
        self.tableView.backgroundColor = UIColor.clear
        // Uncomment the following line to preserve selection between presentations
        // self.clearsSelectionOnViewWillAppear = false

        // Uncomment the following line to display an Edit button in the navigation bar for this view controller.
        // self.navigationItem.rightBarButtonItem = self.editButtonItem
    }
    

    // MARK: - Table view data source

    override func numberOfSections(in tableView: UITableView) -> Int {
        // #warning Incomplete implementation, return the number of sections
        return 1
    }

    override func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        // #warning Incomplete implementation, return the number of rows
        return settingsSubSections.count
    }
    override func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat{
        return 100.0;//Custom row height
    }
    /*override func performSegue(withIdentifier identifier: String, sender: Any?) {
        let subMenu = (sender as AnyObject).text!
        //print("\(subMenu) selected")
        
    }*/
    override func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        if indexPath == [0, 0]{
            //General
            performSegue(withIdentifier: "GeneralSegue", sender: nil)
        }
        else if indexPath == [0, 1]{
            //Account
            performSegue(withIdentifier: "AccountSegue", sender: nil)
        }
        else if indexPath == [0, 2]{
            //About Us
            performSegue(withIdentifier: "AboutUsSegue", sender: nil)
        }
        else if indexPath == [0, 7]{
            //Log Out
        }
        else{
            //do nothing
        }
        
        //performSegue(withIdentifier: "GeneralSegue", sender: indexPath)
    }
    
    override func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "Settings Cell", for: indexPath)

        // Configure the cell...
        cell.textLabel?.text = settingsSubSections[indexPath[1]]
        cell.backgroundColor = UIColor.clear
        cell.textLabel?.textColor = UIColor.white
        cell.textLabel?.font = UIFont.boldSystemFont(ofSize: 30.0)
        cell.textLabel?.textAlignment = NSTextAlignment.center
        return cell
    }

    /*
    // Override to support conditional editing of the table view.
    override func tableView(_ tableView: UITableView, canEditRowAt indexPath: IndexPath) -> Bool {
        // Return false if you do not want the specified item to be editable.
        return true
    }
    */

    /*
    // Override to support editing the table view.
    override func tableView(_ tableView: UITableView, commit editingStyle: UITableViewCell.EditingStyle, forRowAt indexPath: IndexPath) {
        if editingStyle == .delete {
            // Delete the row from the data source
            tableView.deleteRows(at: [indexPath], with: .fade)
        } else if editingStyle == .insert {
            // Create a new instance of the appropriate class, insert it into the array, and add a new row to the table view
        }    
    }
    */

    /*
    // Override to support rearranging the table view.
    override func tableView(_ tableView: UITableView, moveRowAt fromIndexPath: IndexPath, to: IndexPath) {

    }
    */

    /*
    // Override to support conditional rearranging of the table view.
    override func tableView(_ tableView: UITableView, canMoveRowAt indexPath: IndexPath) -> Bool {
        // Return false if you do not want the item to be re-orderable.
        return true
    }
    */

    
    // MARK: - Navigation

    // In a storyboard-based application, you will often want to do a little preparation before navigation
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        // Get the new view controller using segue.destination.
        // Pass the selected object to the new view controller.
        
        /*let destination = segue.destination as! ViewController
        
        let subMenu = (sender as AnyObject).text!
        
        destination.subSettingMenu = subMenu!*/
        
        /*
        let destination = segue.destination as! ViewController
                
        //get stateName from the UITableViewCell that was tapped
        let subMenu = (sender as AnyObject).text!
        destination.subSettingMenu = subMenu
        
        if subMenu == "General"{
            //do something
            print("\(subMenu) 1Tapped")
        }
        else if subMenu == "Account"{
            //Do something
            print("\(subMenu) 2Tapped")
        }
        else if subMenu == "About Us"{
            //do something
            print("\(subMenu) 3Tapped")
        }
        else if subMenu == "Log Out"{
            print("\(subMenu) 4Tapped")
        }
        else{
            //do nothing
        }*/
    }
    

}
