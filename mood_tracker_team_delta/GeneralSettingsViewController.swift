//
//  GeneralSettingsViewController.swift
//  mood_tracker_team_delta
//
//  Created by william on 4/11/22.
//

import UIKit

class GeneralSettingsViewController: UIViewController {

    @IBOutlet weak var notificationsSwitch: UISwitch!
    @IBOutlet weak var notificationsSwitchSubtextLabel: UILabel!
    @IBOutlet weak var dailyNotificationTimePicker: UIDatePicker!
    @IBOutlet weak var saveChangesButton: UIButton!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        

        // Do any additional setup after loading the view.
    }
    // MARK: - Action Handlers

    

    @IBAction func notificationsSwitched(_ sender: Any) {
        if notificationsSwitch.isOn{
            notificationsSwitchSubtextLabel.text = "On"
        }
        else{
            notificationsSwitchSubtextLabel.text = "Off"
        }
    }
    @IBAction func saveChangesTapped(_ sender: Any) {
        //SOURCE : https://www.donnywals.com/scheduling-daily-notifications-on-ios-using-calendar-and-datecomponents/
        
        UNUserNotificationCenter.current().removeAllPendingNotificationRequests()
        //If notifications switch is on, send the new notifications settings to the notificationCenter
        if notificationsSwitch.isOn{
            
            let timePickerComponents = Calendar.current.dateComponents([.hour, .minute], from: dailyNotificationTimePicker.date)
            
            UNUserNotificationCenter.current().requestAuthorization(options: [.alert, .sound, .badge]) { success, error in

              if error == nil && success {
                print("we have permission")
              } else {
                print("something went wrong or we don't have permission")
              }
            }
            // 1
            var dateComponents = DateComponents()
            dateComponents.hour = timePickerComponents.hour!
            dateComponents.minute = timePickerComponents.minute!
            let trigger = UNCalendarNotificationTrigger(dateMatching: dateComponents, repeats: true)

            // 2
            let content = UNMutableNotificationContent()
            content.title = "Daily Mood Tracker"
            content.body = "Don't forget to log your day!"

            let randomIdentifier = UUID().uuidString
            let request = UNNotificationRequest(identifier: randomIdentifier, content: content, trigger: trigger)

            // 3
            UNUserNotificationCenter.current().add(request) { error in
              if error != nil {
                print("something went wrong")
              }
            }
        }
        //Else, do nothing because we have already cleared the notifications
        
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
