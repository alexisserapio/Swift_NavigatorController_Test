//
//  TableViewController.swift
//  NavigatorController
//
//  Created by UNAM on 08/08/25.
//

import UIKit

class TableViewController: UITableViewController {

    override func viewDidLoad() {
        super.viewDidLoad()

        // Uncomment the following line to preserve selection between presentations
        // self.clearsSelectionOnViewWillAppear = false

        // Uncomment the following line to display an Edit button in the navigation bar for this view controller.
        // self.navigationItem.rightBarButtonItem = self.editButtonItem
    }
    
    override func tableView(_ tableview: UITableView, didSelectRowAt indexPath: IndexPath){
        let sectionRowTuple = (indexPath.section, indexPath.row)
        
        print("Section: \(sectionRowTuple.0), row: \(sectionRowTuple.1)")
        
        switch sectionRowTuple{
        case (1,0):
            performSegue(withIdentifier: "socialSegue", sender: self)
        case (2,0):
            performSegue(withIdentifier: "musicSegue", sender: self)
        case (2,1):
            performSegue(withIdentifier: "sportsSegue", sender: self)
        
        default:
            break
        }
        
    }

}
