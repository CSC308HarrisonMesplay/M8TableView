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
}
extension ViewController: UITableViewDelegate {
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) -> String {
        switch indexPath.section {
        case 0:
            return "You selected \(fruits[indexPath.row])"
        case 1:
            return "You selected \(vegetables[indexPath.row])"
        default:
            return ""
        }
    }
}

    extension ViewController: UITableViewDataSource {
        func numberOfSections(in tableView: UITableView) -> Int {
            return 2
        }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection selection: Int) -> Int {
        print("#1.", #function)
        return fruits.count
        switch selection{
            case 0:
                return fruits.count
            case 1:
                return vegetables.count
            default:
                return 0
        }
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
    
    func tableView(_ tableView: UITableView, titleForHeaderInSection selection: Int) -> String? {
        switch selection {
        case 0:
            return "Fruits"
        case 1:
            return "Vegetables"
        default:
            return nil
        }
    }
    
    func tableView(_ tableView: UITableView, titleForFooterInSection selection: Int) -> String? {
        switch selection {
        case 0:
            return "Fruits"
        case 1:
            return "Vegetables"
        default:
            return nil
        }
    }
}

