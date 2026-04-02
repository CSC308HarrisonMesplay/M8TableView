//
//  ViewController.swift
//  M8TableView
//
//  Created by Mesplay, Harrison W. on 4/2/26.
//

import UIKit

class ViewController: UIViewController {
    let fruits = ["Apple", "Banana", "Strawberry", "Mango", "Grapes"]
    let vegetables = ["Carrot", "Broccoli", "Spinach", "Onion", "Potato"]


    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
        
    }
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        print("#1.", #function)
        return fruits.count
        /*switch selection{
            case 0:
            
            case 1:
            
            default:
            
        }*/
    }
    //called repeatedly
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        print("#1", #function, indexPath)
        let cell = tableView.dequeueReusableCell(withIdentifier: "cell", for: indexPath)
        switch indexPath.section {
            case 0:
            cell.textLabel?.text = fruits[indexPath.row]
        case 1:
            cell.textLabel?.text = vegetables[indexPath.row]
        default:
            break
        }
        return cell
    }
    
}

