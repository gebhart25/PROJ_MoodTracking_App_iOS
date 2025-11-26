//
//  StatisticsViewController.swift
//  mood_tracker_team_delta
//
//  Created by william on 3/14/22.
//

import UIKit

class StatisticsViewController: UIViewController, UITableViewDelegate, UITableViewDataSource {

    @IBOutlet var label: UILabel!
    @IBOutlet var table: UITableView!
    @IBOutlet var rateDate: UILabel!
    
    var stat = [Table]()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        label.backgroundColor = UIColor.lightGray

        // Do any additional setup after loading the view.
        //Make the nav bar transparent on this page
        self.navigationController!.navigationBar.setBackgroundImage(UIImage(), for: .default)
        self.navigationController!.navigationBar.shadowImage = UIImage()
        self.navigationController!.navigationBar.isTranslucent = true
        
    }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {

            return stat.count // statistics count will be the lists' length

        }

        

        //returning the cell

        func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {

            let cell = table.dequeueReusableCell(withIdentifier: "cell")

            

            cell?.textLabel?.text = stat[indexPath.row].rateDate

            cell?.detailTextLabel?.text = stat[indexPath.row].email

            

            return cell!

        }



        func parseData() {

            

            stat = []

            

            //url of the php file

            let url = "https://cs.okstate.edu/~kfritz/stat.php"

            var request = URLRequest(url: URL(string:url)!)

            request.httpMethod = "GET"

            

            let configuration = URLSessionConfiguration.default

            let session = URLSession(configuration: configuration, delegate: nil, delegateQueue: OperationQueue.main)

            let task = session.dataTask(with: request) { (data, response, error) in

                if (error != nil) {

                    print("Error")

                }

                else {

                    do {

                        //pulling the data from JSON

                        let fetchData = try JSONSerialization.jsonObject(with: data!, options: .mutableLeaves) as! NSArray

                        for eachFetchState in fetchData {

                            

                            let eachState = eachFetchState as! [String : Any]

                            let rateDate = eachState["rateDate"] as! String

                            let email = eachState["email"] as! String

                            

                            self.stat.append(Table(rateDate : rateDate, email : email))

                        }

                        self.table.reloadData()

                    }

                    catch{

                        print("Error2")

                    }

                }

            }

        task.resume()

    }



    }



    //class for the table columns

    class Table {

        var rateDate : String

        var email : String

        

        init(rateDate : String , email : String) {

            self.rateDate = rateDate

            self.email = email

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

    /*
    // MARK: - Navigation

    // In a storyboard-based application, you will often want to do a little preparation before navigation
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        // Get the new view controller using segue.destination.
        // Pass the selected object to the new view controller.
    }
    */
